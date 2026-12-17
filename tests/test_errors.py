"""Errors must come with a reason, never as a bare ERROR."""

import shutil

import pytest

from hdl_verify import verify
from hdl_verify.core import _one_line

requires_iverilog = pytest.mark.skipif(
    shutil.which("iverilog") is None, reason="iverilog not installed"
)


def test_one_line_squeezes_and_truncates():
    text = "a.v:3: syntax error\n\n  b.v:4: bad thing\n" + "x" * 400
    out = _one_line(text, limit=60)
    assert "\n" not in out
    assert out.startswith("a.v:3: syntax error | b.v:4: bad thing")
    assert out.endswith("...")


@requires_iverilog
def test_uncompilable_candidate_is_explained(tmp_path):
    bad = tmp_path / "adder_4bit.v"
    bad.write_text("module adder_4bit (input a, output y); assign y = ; endmodule\n")
    report = verify("arithbench/adders/adder_4bit.v", str(bad))
    assert report.fuzz_verdict == "ERROR"
    assert any("simulation could not compile" in e for e in report.errors)
