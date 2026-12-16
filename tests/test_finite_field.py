"""Ground-truth checks for the GF(2^m) multipliers in ArithBench."""

import shutil

import pytest

from hdl_verify import verify

requires_tools = pytest.mark.skipif(
    shutil.which("yosys") is None or shutil.which("iverilog") is None,
    reason="yosys or iverilog not installed",
)

FIELDS = ["gf16_mult", "gf256_aes_mult", "gf16_aop_mult", "gf1024_aop_mult"]


@requires_tools
@pytest.mark.parametrize("name", FIELDS)
def test_reference_matches_independent_flat_network(name):
    """The shift-and-add reference equals a flat XOR/AND network: proven."""
    ref = f"arithbench/finite_field/{name}.v"
    alt = f"tests/data/gf_alt/{name}.v"
    report = verify(ref, alt)
    assert report.formal_verdict == "PASS"
    assert report.fuzz_verdict == "PASS"


@requires_tools
def test_wrong_reduction_polynomial_is_caught():
    """A multiplier using the wrong polynomial (a typical LLM slip) must FAIL."""
    report = verify(
        "arithbench/finite_field/gf16_mult.v",
        "arithbench/finite_field/gf16_aop_mult.v",
    )
    assert report.formal_verdict == "FAIL"
