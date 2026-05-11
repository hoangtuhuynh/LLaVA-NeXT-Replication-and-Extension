# POPE error analysis (rubric “analysis depth”)

Your Colab run saved per-example outputs in `*_samples_pope.jsonl`. Each line is JSON with at least:

- `input` — prompt text  
- `target` — gold yes/no  
- `filtered_resps` — parsed model answer  
- `pope_accuracy` → `score` — 1.0 if correct, else 0.0  

## Quick workflow

1. Point to your jsonl (from `pope_run_artifacts.zip` after unzip, or `results_colab_extract/...`).
2. Run:

   ```bash
   python scripts/pope_list_errors.py path/to/20260509_*_samples_pope.jsonl --max 30
   ```

3. From the printed errors, pick **3–5** representative cases for the paper:
   - false **yes** on absent object (hallucination)
   - false **no** on present object (miss)
   - quirky wording / parsing if any

4. In the paper: short **table or bullet list** (prompt snippet, gold, prediction). Optional: 1–2 **categories** with rough counts (estimate from error list or simple script).

## Optional deeper checks

- **Yes-bias:** relate to aggregate `pope_yes_ratio` from `*_results.json`.
- **Length:** if responses are verbose despite prompt, note impact on parsing (your task uses short answers).

No extra GPU required — this is offline analysis on the saved jsonl.

## Baseline run (2026-05-09): error mining summary

**Source:** `20260509_172606_samples_pope.jsonl` (inside `pope_run_artifacts.zip`, path under `results/pope_20260509_092547/lmms-lab__llama3-llava-next-8b/`).

**Aggregate:** `python scripts/pope_list_errors.py …/20260509_172606_samples_pope.jsonl` → **1091** mistakes / **9000** rows (~**12.1%** error rate; consistent with `pope_accuracy` ≈ 0.8788).

**Representative mistakes (for the PDF):** pick a short quote of `input`, gold **yes/no**, and parsed answer.

| Pattern | Example (paraphrase) | Gold | Pred |
|--------|----------------------|------|------|
| False **yes** (object absent) | “Is there a **car** in the image?” | no | Yes |
| False **no** (object present) | “Is there a **car** in the image?” | yes | No |
| False **yes** (truck) | “Is there a **truck** in the image?” | no | Yes |
| False **no** (bed / small or partial) | “Is there a **bed** in the image?” | yes | No |
| False **no** (person) | “Is there a **person** in the image?” | yes | No |

Early errors in the jsonl skew toward **vehicles** and **common COCO objects**; for the paper you can note **false yes** (hallucination) vs **false no** (miss) using a few **doc_id** / **question_id** pairs from your own script output.

**Tip:** Re-run with `--max 50` and skim for categories (yes-bias vs conservative no).

## Stratified accuracy (extension)

POPE’s `category` field (**adversarial** / **popular** / **random**) is aligned to lmms-eval **`doc_id`** (HF `test` split row index). Run:

```bash
python scripts/pope_stratified_report.py path/to/*_samples_pope.jsonl
```

See **`README.md`** for baseline per-category numbers and **`docs/EXTENSION_PLAN.md`** for interpretation.
