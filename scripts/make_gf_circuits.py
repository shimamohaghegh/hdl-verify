"""
make_gf_circuits.py -- generate the finite-field GF(2^m) multiplier circuits.

Run from the project root:

    python scripts/make_gf_circuits.py

For every field it writes TWO independent implementations:

  arithbench/finite_field/<name>.v     reference: textbook shift-and-add loop
  tests/data/gf_alt/<name>.v           alternative: flat XOR/AND network

The tool proves the two are equivalent (see tests/test_finite_field.py), which
is the ground-truth check for the reference. Both use the polynomial basis:
bit i of a, b, c is the coefficient of x^i, and c = a * b mod p(x).
"""

import os

# name, m, low part of p(x) (p(x) = x^m + low), description of the polynomial
FIELDS = [
    ("gf16_mult", 4, 0x3, "x^4 + x + 1"),
    ("gf256_aes_mult", 8, 0x1B, "x^8 + x^4 + x^3 + x + 1 (AES)"),
    ("gf16_aop_mult", 4, 0xF, "x^4 + x^3 + x^2 + x + 1 (all-one polynomial)"),
    ("gf1024_aop_mult", 10, 0x3FF, "x^10 + x^9 + ... + x + 1 (all-one polynomial)"),
]


def gf_mul(a, b, m, low):
    """Reference model in Python: shift-and-add."""
    r, t = 0, a
    for i in range(m):
        if (b >> i) & 1:
            r ^= t
        top = (t >> (m - 1)) & 1
        t = (t << 1) & ((1 << m) - 1)
        if top:
            t ^= low
    return r


def reduction_table(m, low):
    """x^k mod p(x) for k = 0 .. 2m-2, each as an m-bit mask."""
    table = []
    cur = 1
    for _ in range(2 * m - 1):
        table.append(cur)
        top = (cur >> (m - 1)) & 1
        cur = (cur << 1) & ((1 << m) - 1)
        if top:
            cur ^= low
    return table


def flat_model(a, b, m, table):
    """Python model of the flat network (what the alternative Verilog does)."""
    d = [0] * (2 * m - 1)
    for i in range(m):
        for j in range(m):
            d[i + j] ^= ((a >> i) & 1) & ((b >> j) & 1)
    c = 0
    for k, dk in enumerate(d):
        if dk:
            c ^= table[k]
    return c


def reference_verilog(name, m, low, poly):
    hi = m - 1
    return f"""// ArithBench-100: GF(2^{m}) multiplier (shift-and-add, behavioral)
// Operation: finite-field multiplication | Bit width: {m}
// Source: textbook polynomial-basis multiplier, p(x) = {poly}
// Ground truth: c = a * b mod p(x); bit i is the coefficient of x^i.
module {name} (
    input  [{hi}:0] a,
    input  [{hi}:0] b,
    output [{hi}:0] c
);
    reg [{hi}:0] r, t;
    integer i;
    always @* begin
        r = {m}'d0;
        t = a;
        for (i = 0; i < {m}; i = i + 1) begin
            if (b[i]) r = r ^ t;
            t = {{t[{m - 2}:0], 1'b0}} ^ (t[{hi}] ? {m}'h{low:X} : {m}'h0);
        end
    end
    assign c = r;
endmodule
"""


def flat_verilog(name, m, low, poly, table):
    hi = m - 1
    lines = [
        f"// Alternative flat XOR/AND implementation of {name} (cross-check only).",
        f"// p(x) = {poly}",
        f"module {name} (",
        f"    input  [{hi}:0] a,",
        f"    input  [{hi}:0] b,",
        f"    output [{hi}:0] c",
        ");",
        f"    wire [{2 * m - 2}:0] d;",
    ]
    for k in range(2 * m - 1):
        terms = [f"(a[{i}] & b[{k - i}])" for i in range(m) if 0 <= k - i < m]
        lines.append(f"    assign d[{k}] = " + " ^ ".join(terms) + ";")
    for j in range(m):
        terms = [f"d[{k}]" for k in range(2 * m - 1) if (table[k] >> j) & 1]
        lines.append(f"    assign c[{j}] = " + " ^ ".join(terms) + ";")
    lines.append("endmodule")
    return "\n".join(lines) + "\n"


def self_check(m, low):
    """Check the Python models agree, and that the structure is a field."""
    table = reduction_table(m, low)
    size = 1 << m
    if m <= 8:
        pairs = [(a, b) for a in range(size) for b in range(size)]
    else:
        import random

        rng = random.Random(1)
        pairs = [(rng.randrange(size), rng.randrange(size)) for _ in range(200_000)]
    for a, b in pairs:
        r = gf_mul(a, b, m, low)
        assert r == flat_model(a, b, m, table), (m, a, b)
        assert r == gf_mul(b, a, m, low), "not commutative"
        if a and b:
            assert r != 0, "zero divisor: p(x) is not irreducible"
    return len(pairs)


def main():
    os.makedirs("arithbench/finite_field", exist_ok=True)
    os.makedirs("tests/data/gf_alt", exist_ok=True)
    for name, m, low, poly in FIELDS:
        n = self_check(m, low)
        table = reduction_table(m, low)
        with open(f"arithbench/finite_field/{name}.v", "w") as fh:
            fh.write(reference_verilog(name, m, low, poly))
        with open(f"tests/data/gf_alt/{name}.v", "w") as fh:
            fh.write(flat_verilog(name, m, low, poly, table))
        print(f"{name}: m={m}, Python models agree on {n} input pairs")


if __name__ == "__main__":
    main()
