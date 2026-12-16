"""
compare_runs.py -- compare two runs of the same circuits (a drift check).

Run from the project root, after running hdl-verify-batch on both folders:

    python scripts/compare_runs.py experiments/qwen experiments/qwen_redo \
        --old-csv experiments/qwen_pilot_results.csv \
        --new-csv experiments/qwen_redo_results.csv \
        --out experiments/drift_report.csv

For every circuit present in both folders it reports whether the Verilog text
is identical, whether the code is identical after removing comments and
whitespace, and whether the verification verdict changed.
"""

import argparse
import csv
import os
import re
import sys

_BLOCK = re.compile(r"/\*.*?\*/", re.DOTALL)
_LINE = re.compile(r"//[^\n]*")


def read(path):
    with open(path, encoding="utf-8", errors="replace") as fh:
        return fh.read()


def normalise(text):
    """Code with comments removed and whitespace collapsed."""
    text = _LINE.sub(" ", _BLOCK.sub(" ", text))
    return re.sub(r"\s+", "", text)


def verdicts(path):
    """Map candidate file name -> overall verdict, from a batch CSV."""
    if not path or not os.path.isfile(path):
        return {}
    with open(path, newline="", encoding="utf-8") as fh:
        return {r["candidate"]: r["overall"] for r in csv.DictReader(fh)}


def main(argv=None):
    p = argparse.ArgumentParser(description="Compare two runs of the same circuits.")
    p.add_argument("old_dir")
    p.add_argument("new_dir")
    p.add_argument("--old-csv", default="")
    p.add_argument("--new-csv", default="")
    p.add_argument("--out", default="")
    args = p.parse_args(argv)

    old = {f for f in os.listdir(args.old_dir) if f.endswith(".v")}
    new = {f for f in os.listdir(args.new_dir) if f.endswith(".v")}
    both = sorted(old & new)
    old_v, new_v = verdicts(args.old_csv), verdicts(args.new_csv)

    rows = []
    for name in both:
        a = read(os.path.join(args.old_dir, name))
        b = read(os.path.join(args.new_dir, name))
        ov, nv = old_v.get(name, "?"), new_v.get(name, "?")
        rows.append(
            {
                "circuit": name,
                "text_identical": "yes" if a == b else "no",
                "code_identical": "yes" if normalise(a) == normalise(b) else "no",
                "old_verdict": ov,
                "new_verdict": nv,
                "verdict_changed": "yes" if ov != nv else "no",
            }
        )

    if not rows:
        print("No circuits with the same file name in both folders.")
        return 1

    cols = list(rows[0].keys())
    widths = {c: max(len(c), *(len(r[c]) for r in rows)) for c in cols}
    print("  ".join(c.ljust(widths[c]) for c in cols))
    print("-" * (sum(widths.values()) + 2 * (len(cols) - 1)))
    for r in rows:
        print("  ".join(r[c].ljust(widths[c]) for c in cols))

    n = len(rows)
    same_text = sum(r["text_identical"] == "yes" for r in rows)
    same_code = sum(r["code_identical"] == "yes" for r in rows)
    changed = sum(r["verdict_changed"] == "yes" for r in rows)
    print(
        f"\nCompared {n} circuits: {same_text} identical text, "
        f"{same_code} identical code (ignoring comments and spacing), "
        f"{changed} verdict changes."
    )
    if old - new or new - old:
        print(f"Only in {args.old_dir}: {sorted(old - new)}")
        print(f"Only in {args.new_dir}: {sorted(new - old)}")

    if args.out:
        with open(args.out, "w", newline="", encoding="utf-8") as fh:
            w = csv.DictWriter(fh, fieldnames=cols)
            w.writeheader()
            w.writerows(rows)
        print(f"Written to {args.out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
