"""
make_prompts.py -- build one LLM prompt per ArithBench circuit.

Run from the project root:

    python scripts/make_prompts.py

It writes experiments/prompts.md. Copy each prompt into the LLM's chat, then
save the answer as experiments/<model>/<circuit>.v (see the printed hint).

Each prompt contains the operation, the behaviour (ground truth) and the exact
module header of the reference, so the candidate has matching port names.
Only the header is shown, never the reference implementation.
"""

import csv
import os
import re
import sys

from hdl_verify.core import _COMMENT_BLOCK, _COMMENT_LINE, top_module

ARITHBENCH = "arithbench"
OUT_DIR = "experiments"

# Structural variants repeat the behaviour of another circuit.
# These two have unspecified behaviour for some inputs, so a correct answer
# could still be marked wrong; leave them out of the first experiment.
SKIP_UNSPECIFIED = {"encoders/encoder_4to2.v", "encoders/priority_encoder_4.v"}


def module_header(path: str, name: str) -> str:
    with open(path, encoding="utf-8", errors="replace") as fh:
        text = fh.read()
    text = _COMMENT_LINE.sub("", _COMMENT_BLOCK.sub("", text))
    m = re.search(r"\bmodule\s+" + re.escape(name) + r"\b.*?\)\s*;", text, re.DOTALL)
    if not m:
        raise ValueError(f"could not find header of {name} in {path}")
    lines = [ln.rstrip() for ln in m.group(0).splitlines() if ln.strip()]
    return "\n".join(lines)


def main() -> int:
    meta_path = os.path.join(ARITHBENCH, "metadata.csv")
    if not os.path.isfile(meta_path):
        print("Run this from the project root (the folder containing arithbench/).")
        return 1

    with open(meta_path, newline="", encoding="utf-8") as fh:
        rows = list(csv.DictReader(fh))

    sections, kept, skipped = [], 0, []
    for row in rows:
        rel = row["filename"]
        stem = os.path.basename(rel)[:-2]
        if stem.endswith("_structural") or rel in SKIP_UNSPECIFIED:
            skipped.append(rel)
            continue
        path = os.path.join(ARITHBENCH, rel)
        header = module_header(path, top_module(path))
        sections.append(
            f"## {stem}\n\n"
            f"Save the answer as: `{stem}.v`\n\n"
            "```text\n"
            "Write a synthesizable, purely combinational Verilog-2001 module.\n\n"
            f"Operation: {row['operation']} (bit width {row['bit_width']})\n"
            f"Behaviour: {row['ground_truth']}\n\n"
            "Use exactly this module name and port list:\n\n"
            f"{header}\n\n"
            "Reply with only the complete Verilog module. No explanation, "
            "no testbench.\n"
            "```\n"
        )
        kept += 1

    os.makedirs(OUT_DIR, exist_ok=True)
    out = os.path.join(OUT_DIR, "prompts.md")
    with open(out, "w", encoding="utf-8") as fh:
        fh.write("# ArithBench prompts\n\n")
        fh.write(
            "Paste each prompt into a NEW chat with the model. Save its answer as\n"
            "`experiments/<model-name>/<circuit>.v`. Keep the exact prompt text:\n"
            "this file is part of the reproducibility record.\n\n"
        )
        fh.write("\n".join(sections))
    print(f"Wrote {kept} prompts to {out}")
    print(f"Left out {len(skipped)} circuits (structural copies / unspecified).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
