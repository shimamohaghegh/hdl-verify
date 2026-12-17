"""
fix_gf_ground_truth.py -- state the field polynomial p(x) in the prompts.

The first finite-field prompts said "c = a * b mod p(x)" but never said which
p(x). A model has to guess, and a correct multiplier for the wrong polynomial
is marked wrong. This script rewrites the ground-truth text of the four
finite-field circuits in arithbench/metadata.csv so it names p(x) exactly.
It changes nothing else, and it is safe to run more than once.

Run from the project root:

    python scripts/fix_gf_ground_truth.py
    python scripts/make_prompts.py
"""

import csv
import sys

META = "arithbench/metadata.csv"

ALL_ONES_10 = " + ".join(f"x^{i}" for i in range(10, 1, -1)) + " + x + 1"

NEW_TEXT = {
    "finite_field/gf16_mult.v": (
        "c = a * b mod p(x) in GF(2^4), where p(x) = x^4 + x + 1; "
        "bit i of a, b, c is the coefficient of x^i"
    ),
    "finite_field/gf256_aes_mult.v": (
        "c = a * b mod p(x) in GF(2^8), where p(x) = x^8 + x^4 + x^3 + x + 1; "
        "bit i of a, b, c is the coefficient of x^i"
    ),
    "finite_field/gf16_aop_mult.v": (
        "c = a * b mod p(x) in GF(2^4), where p(x) = x^4 + x^3 + x^2 + x + 1; "
        "bit i of a, b, c is the coefficient of x^i"
    ),
    "finite_field/gf1024_aop_mult.v": (
        f"c = a * b mod p(x) in GF(2^10), where p(x) = {ALL_ONES_10}; "
        "bit i of a, b, c is the coefficient of x^i"
    ),
}


def main() -> int:
    try:
        # Keep the file's own line endings so only the four rows change.
        with open(META, "rb") as fh:
            eol = "\r\n" if b"\r\n" in fh.read(4096) else "\n"
        with open(META, newline="", encoding="utf-8") as fh:
            reader = csv.DictReader(fh)
            fields = reader.fieldnames
            rows = list(reader)
    except FileNotFoundError:
        print("Run this from the project root (the folder containing arithbench/).")
        return 1

    changed = 0
    for row in rows:
        new = NEW_TEXT.get(row["filename"])
        if new and row["ground_truth"] != new:
            row["ground_truth"] = new
            changed += 1

    with open(META, "w", newline="", encoding="utf-8") as fh:
        writer = csv.DictWriter(fh, fieldnames=fields, lineterminator=eol)
        writer.writeheader()
        writer.writerows(rows)

    print(f"Updated {changed} rows in {META}.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
