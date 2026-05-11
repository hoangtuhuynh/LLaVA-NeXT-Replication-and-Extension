#!/usr/bin/env python3
"""List POPE mistakes from lmms-eval *_samples_pope.jsonl (offline analysis)."""

from __future__ import annotations

import argparse
import json
from pathlib import Path


def main() -> None:
    p = argparse.ArgumentParser(description="Print POPE rows where pope_accuracy score < 1")
    p.add_argument("jsonl", type=Path, help="Path to *_samples_pope.jsonl")
    p.add_argument("--max", type=int, default=50, help="Max error lines to print")
    args = p.parse_args()

    n_total = 0
    n_err = 0
    with args.jsonl.open(encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            n_total += 1
            row = json.loads(line)
            acc = row.get("pope_accuracy") or {}
            score = acc.get("score", 1.0)
            if score >= 1.0:
                continue
            n_err += 1
            if n_err <= args.max:
                gt = acc.get("ground_truth")
                pred = acc.get("prediction")
                qid = acc.get("question_id")
                print(f"--- error #{n_err} doc_id={row.get('doc_id')} q={qid} ---")
                print(f"gold={gt!r} pred={pred!r}")
                print(f"input: {row.get('input', '')[:500]}")
                print(f"resp: {row.get('filtered_resps', '')!r}")
                print()

    print(f"Total rows: {n_total}  Errors: {n_err}")


if __name__ == "__main__":
    main()
