#!/usr/bin/env python3
"""Report POPE accuracy stratified by lmms-lab/POPE `category` (random / popular / adversarial).

Uses your existing lmms-eval `*_samples_pope.jsonl` and the HF dataset **row order**:
`doc_id` in the jsonl matches the `test` split index (0..8999). Do **not** join on
`question_id` alone — it repeats across the three 3k blocks.

No GPU; needs `datasets` and HF token if the dataset gate requires it.

Example:
  huggingface-cli login
  python scripts/pope_stratified_report.py path/to/20260509_*_samples_pope.jsonl
"""

from __future__ import annotations

import argparse
import json
from collections import defaultdict
from pathlib import Path


def load_index_category_list() -> list[str]:
    from datasets import load_dataset

    ds = load_dataset("lmms-lab/POPE", split="test", token=True)
    return [str(row["category"]) for row in ds]


def main() -> None:
    p = argparse.ArgumentParser(description="POPE accuracy by category (random/popular/adversarial)")
    p.add_argument("jsonl", type=Path, help="Path to *_samples_pope.jsonl from lmms-eval")
    args = p.parse_args()

    idx_to_cat = load_index_category_list()

    # category -> [correct count, total count]
    stats: dict[str, list[int]] = defaultdict(lambda: [0, 0])

    n_missing = 0
    with args.jsonl.open(encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            row = json.loads(line)
            acc = row.get("pope_accuracy") or {}
            score = float(acc.get("score", 0.0))
            doc_id = row.get("doc_id")
            if doc_id is None:
                n_missing += 1
                continue
            i = int(doc_id)
            if i < 0 or i >= len(idx_to_cat):
                n_missing += 1
                continue
            cat = idx_to_cat[i]
            stats[cat][1] += 1
            if score >= 1.0:
                stats[cat][0] += 1

    print("| category    | correct | total | accuracy |")
    print("|-------------|--------:|------:|---------:|")
    grand_c, grand_t = 0, 0
    for cat in sorted(stats.keys()):
        c, t = stats[cat]
        grand_c += c
        grand_t += t
        acc = c / t if t else 0.0
        print(f"| {cat:11} | {c:7} | {t:5} | {acc:8.4f} |")
    if grand_t:
        print(f"| **overall** | {grand_c:7} | {grand_t:5} | {grand_c / grand_t:8.4f} |")
    if n_missing:
        print(f"\n# rows skipped (missing/out-of-range doc_id): {n_missing}", flush=True)


if __name__ == "__main__":
    main()
