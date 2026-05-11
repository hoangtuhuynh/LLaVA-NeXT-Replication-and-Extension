# Where the official POPE numbers live

Full baseline evaluation was run on **Google Colab** (sufficient GPU). Artifacts are bundled for reproducibility and grading.

## Primary metrics (baseline)

| Field | Value |
|------|--------|
| `pope_accuracy` | **0.8788** |
| `pope_f1_score` | **0.8666** |
| Effective samples | **9000** |

Source JSON (inside Colab zip / local extract):

`results/pope_20260509_092547/lmms-lab__llama3-llava-next-8b/20260509_172606_results.json`

Per-example log:

`.../20260509_172606_samples_pope.jsonl`

## Local copies

- **`pope_run_artifacts.zip`** — archive from Colab; unzip anywhere.
- **`results_colab_extract/`** — optional local mirror after unzip (may be gitignored / not committed).

## What to cite vs paper

**Comparison note:** Li et al. (2024) does **not** publish a POPE table row for **`lmms-lab/llama3-llava-next-8b`**. Their main results focus on **LLaVA-OneVision** (e.g. Qwen-2 variants). For the course PDF:

- Report **`pope_accuracy` ≈ 0.8788** as **your** `lmms-eval` baseline for this checkpoint.
- Cite Li et al. for **method lineage** and **task motivation**, not as a direct numeric baseline for this checkpoint.
- Summarize **comparability** (same HF ID, POPE split, toolkit, commits) in the Replication section—see **`README.md` → “Replication gap / comparability”.**
- If you discover an **official** POPE number for this exact release later, add it with a link; otherwise keep the caveat explicit.

## Eval configuration snapshot

Recorded in results JSON `config.model_args`:

`pretrained=lmms-lab/llama3-llava-next-8b,conv_template=llava_llama_3,attn_implementation=sdpa`
