# Extension plan (for paper + optional implementation)

Course requirement: **more than hyperparameter tuning**. You may write this as **future work** in the PDF and still score well if the plan is rigorous; **implementation is bonus**.

## Choice for this repository

| Item | Decision |
|------|----------|
| **Primary extension (implemented)** | **Option B — robustness:** stratified POPE accuracy (**adversarial / popular / random**) via `scripts/pope_stratified_report.py` on your `*_samples_pope.jsonl`. Same baseline model; new analysis, no train/inference rerun. |
| **Option A (LoRA / QLoRA)** | **Optional / bonus:** needs strong GPU, non-POPE instruction data, and upstream `llava/train` (see **§ LoRA follow-up** below). Not required for the implemented extension row in **`README.md`**. |

Change the table above if you add a LoRA checkpoint and a second full POPE eval.

## Option A (recommended): Efficiency — LoRA / QLoRA fine-tune + POPE

**Idea:** freeze most of LLaVA-NeXT, train lightweight adapters on the same vision-language objective or instruction data, then evaluate POPE.

**Hypothesis:** adapters recover most of the baseline `pope_accuracy` at lower train memory / fewer tunable parameters.

**Protocol (measurable):**

1. Start from released checkpoint `lmms-lab/llama3-llava-next-8b` (or smaller proxy if compute-limited — document any change).
2. Apply LoRA (e.g. attention projections + optionally mm projector) with rank \(r\) fixed (document \(r\), targets, alpha).
3. Train with fixed seeds; log GPU hours and checkpoint step.
4. Evaluate with **same** `lmms_eval` task `pope`, same `generation_kwargs` as baseline.
5. **Report:** `pope_accuracy` vs your documented baseline (e.g. **0.8788** in `README.md`); add F1 / yes-ratio if useful.

**Success criteria (example):** within X points of baseline accuracy, or best tradeoff under Y GPU-hours (state X, Y honestly).

**Risks:** data license, overfitting, mismatch with paper’s “full finetune” story — acknowledge in text.

**Repo hook:** use `scripts/train_baseline.sh` as a template; add a new script only if you actually run training.

### LoRA follow-up (if you want the training bonus later)

1. Use **LLaVA-NeXT** `llava/train/train_mem.py` with `--lora_enable` (see upstream `scripts/train/README.md` and issues for Llama-3 checkpoints). Train on **instruction data**, not on POPE labels, to avoid leaking the eval set.
2. Export merged weights or adapter + `non_lora_trainables.bin` per `llava/model/builder.py` (PEFT merge path).
3. Point **`PRETRAINED`** at the merged folder (or documented adapter load path) and rerun `scripts/eval_pope.sh` / `eval_pope.ps1`.
4. Add a **`README.md`** table row: LoRA fine-tune vs frozen baseline `pope_accuracy`.

## Option B: Robustness — POPE variants / splits (**implemented**)

**Idea:** evaluate whether mistakes concentrate in POPE subsets (e.g. random vs popular vs adversarial **if exposed as separate lmms-eval tasks**).

**Protocol:** same model; run additional `--tasks` if your lmms-eval version lists subtasks; compare accuracies and error overlap.

**Analysis:** cite confusion patterns from `samples_pope.jsonl` (false “yes”, etc.).

**This repo:** run (after `huggingface-cli login`):

`python scripts/pope_stratified_report.py path/to/*_samples_pope.jsonl`

Baseline stratified numbers (Colab run `20260509_172606`):

| category    | accuracy |
|-------------|---------:|
| adversarial | 0.8673   |
| popular     | 0.8813   |
| random      | 0.8877   |
| overall     | 0.8788   |

Interpretation: **adversarial** POPE is hardest (co-occurrence bias); **random** is easiest — aligns with POPE’s design.

## What to ship without coding

- Pick **one** option as the main extension section.
- Include: motivation, related work pointers, method sketch, evaluation protocol, risks, expected outcomes.
