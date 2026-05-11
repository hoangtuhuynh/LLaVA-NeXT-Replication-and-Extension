# LLaVA-NeXT Replication and Extension (Advanced NLP Course Project)

This repository contains our final project for Advanced NLP:

- **Paper:** LLaVA-NeXT / LLaVA-OneVision: Easy Visual Task Transfer (Li et al., 2024)
- **Paper link:** https://arxiv.org/abs/2408.03326
- **Official code:** https://github.com/LLaVA-VL/LLaVA-NeXT

Our goal is to (1) replicate core results from the original work under our compute constraints, and (2) propose a meaningful extension aligned with course requirements.

## Team Members

- Hoang Tu Huynh
- Thoa Nguyen

## Repository Structure

- `scripts/` - Training and evaluation entrypoint scripts (`pope_stratified_report.py` = extension: per-category POPE accuracy)
- `docs/POPE_REPLICATION.md` - **Locked benchmark:** POPE via `lmms-eval` (per LLaVA-NeXT docs)
- `docs/PHASE2_CHECKLIST.md` - Rubric-aligned finish line before the EMNLP PDF
- `docs/PROJECT_HANDOFF.md` - Short project context for collaborators
- `docs/EXTENSION_PLAN.md` - Extension options (efficiency vs robustness) for the paper
- `docs/ANALYSIS_POPE.md` - How to mine `*_samples_pope.jsonl` for error analysis
- `docs/RESULTS_ARTIFACTS.md` - Where Colab metrics / jsonl live (`pope_run_artifacts.zip`)
- `results/` - Logs, checkpoints metadata, and sample outputs from full runs (often gitignored; keep `pope_run_artifacts.zip` or Drive link for graders)
- `PROJECT_PLAN.md` - Milestones and rubric-mapped execution plan
- `requirements.txt` - Python dependencies for reproducibility (install LLaVA-NeXT + lmms-eval per docs)

## Environment Setup

1. Create and activate a virtual environment:
   - Windows PowerShell:
     - `python -m venv .venv`
     - `.venv\Scripts\Activate.ps1`  
       If you see *“running scripts is disabled”*, use one of:  
       `powershell -ExecutionPolicy Bypass -File .venv\Scripts\Activate.ps1`  
       or **Command Prompt:** `.\.venv\Scripts\activate.bat`  
       or skip activation and call `.\.venv\Scripts\python.exe` / `pip.exe` directly.
2. Install dependencies:
   - `pip install --upgrade pip`
   - `pip install -r requirements.txt`
   - **RTX 50-series (CUDA sm_120):** stable PyTorch wheels may not support your GPU yet (`no kernel image is available`). Use a **nightly** build with a recent CUDA, for example:
     - `pip install --upgrade --pre torch torchvision torchaudio --index-url https://download.pytorch.org/whl/nightly/cu128`
3. Install **LLaVA-NeXT** and **lmms-eval** (required for POPE; versions should match upstream README):
   - `pip install git+https://github.com/LLaVA-VL/LLaVA-NeXT.git`
   - `pip install git+https://github.com/EvolvingLMMs-Lab/lmms-eval.git`
4. **Required for POPE:** `huggingface-cli login` (the `pope` task sets `token: True` for `lmms-lab/POPE`).

Full step-by-step: **`docs/POPE_REPLICATION.md`**.

## Baseline replication (POPE)

**Benchmark:** POPE. **Metrics:** report **`pope_accuracy`** as the primary number (plus F1 etc. from the same run if useful).

1. (Optional) Clone upstream to pin a commit: `third_party/LLaVA-NeXT` — record `git rev-parse HEAD` below.
2. Run evaluation (Git Bash or WSL on Windows):
   - `bash scripts/eval_pope.sh`
   - Or PowerShell: `.\scripts\eval_pope.ps1`
3. Alias: `bash scripts/eval_baseline.sh` runs the same POPE script.
4. Override model if needed; default matches LLaVA-NeXT–documented Llama 3 + LLaVA-NeXT (HF), for example:
   - `export PRETRAINED=lmms-lab/llama3-llava-next-8b`
   - `export CONV_TEMPLATE=llava_llama_3`

Training (if required for your course scope) stays in `scripts/train_baseline.sh` as a template; many teams replicate **released checkpoints** on POPE first, then train if needed.

> Note: Default `attn_implementation=sdpa` avoids flash-attn. See `docs/POPE_REPLICATION.md` for pitfalls.

## Results Table (Fill During Experiments)

| Setting | Benchmark | Metric | Original Paper | Our Reproduction |
|---|---|---|---:|---:|
| Baseline (`lmms-lab/llama3-llava-next-8b`) | POPE | pope_accuracy | **No direct row in Li et al. (2024).** Main tables report **LLaVA-OneVision** (e.g. Qwen-2 backbones), not this HF checkpoint on POPE. Treat our number as an **lmms-eval** baseline for this release; cite Li et al. for model lineage and task framing only. | **0.8788** (87.88%) |
| Same run (optional) | POPE | pope_f1_score | — | **0.8666** |

### Extension (implemented): POPE stratified robustness

Same baseline checkpoint and jsonl; **no extra GPU**. Splits follow **`lmms-lab/POPE`** (`doc_id` = dataset row index). Reproduce:

`python scripts/pope_stratified_report.py path/to/*_samples_pope.jsonl`  
(requires `datasets`, `huggingface-cli login` for gated data)

| POPE category | pope_accuracy (our Colab run) |
|---------------|------------------------------:|
| adversarial   | **0.8673** |
| popular       | **0.8813** |
| random        | **0.8877** |
| overall       | **0.8788** |

**Paper angle:** adversarial subsets probe co-occurrence bias; lower accuracy there is expected. Optional **LoRA** fine-tuning (efficiency extension) remains future work — see **`docs/EXTENSION_PLAN.md`**.

Full Colab output (9000 samples, no `--limit`): see **`docs/RESULTS_ARTIFACTS.md`** and `pope_run_artifacts.zip` → `results/pope_20260509_092547/lmms-lab__llama3-llava-next-8b/20260509_172606_results.json`. Total eval wall time ~**3.5 h** (`total_evaluation_time_seconds` ≈ 12628).

### Replication gap / comparability (for the PDF)

- **Checkpoint:** We evaluate the released Hugging Face model **`lmms-lab/llama3-llava-next-8b`** with **`conv_template=llava_llama_3`** and **`attn_implementation=sdpa`**, as recorded in the results JSON `config.model_args`.
- **Benchmark:** POPE via **`lmms-eval`** task `pope` and dataset **`lmms-lab/POPE`** (9000 examples), primary metric **`pope_accuracy`**.
- **Paper tables:** Li et al. (2024) emphasize **LLaVA-OneVision** results; we do **not** claim a numeric match to a specific printed POPE cell for this HF ID. If you later find an official POPE score for this checkpoint (e.g. model card or LLaVA-NeXT eval docs), add it as a second column or footnote—do not copy a Qwen-row as if it were this model.
- **Version drift:** Exact `lmms-eval` / `transformers` / decoding defaults may differ from any third-party leaderboard; we pin **upstream commit hashes** (below) and ship **`pope_run_artifacts.zip`** for graders.

### If the instructor wants a “paper vs ours” comparison

That request is reasonable; the constraint is **what is actually in the PDF**, not willingness to compare.

1. **Apples-to-apples POPE score** — Only compare to a **printed POPE number for the same public checkpoint** (or the same model name in the paper). Li et al. (2024) does **not** give POPE for **`lmms-lab/llama3-llava-next-8b`**, so there is **no** single “paper cell” to match. Stating that explicitly **is** the correct scholarly answer; inventing a number from a **Qwen / OneVision** row would be misleading.

2. **Valid comparisons you *can* make to the original paper**
   - **Task & protocol:** Same benchmark family (**POPE**, object-level yes/no), evaluated through the **LLaVA-NeXT–documented** `lmms-eval` path you used—show you followed the lineage from the paper’s codebase line.
   - **Qualitative:** Error patterns (false yes vs false no) vs what the paper argues about hallucination / grounding—supported by your `*_samples_pope.jsonl` analysis.
   - **Optional second row (clearly labeled):** If the paper reports **POPE for LLaVA-OneVision** (or another named variant), you may add a row *“Li et al. Table X, model Y (different backbone than ours)”* for **context only**, with a footnote: *not the same weights as our HF baseline*. That satisfies “compare to the paper” without pretending the checkpoints match.

3. **If they insist on a single numeric gap** — Ask whether they accept **(a)** an official number from the **Hugging Face model card** or **LLaVA-NeXT eval README** for this checkpoint, if one exists, or **(b)** re-running **the exact model** in a paper table that *does* list POPE (would require compute + that checkpoint access). Either is a fair interpretation of “compare”; forcing a match to a non-existent row is not.

**Offline error mining:** `python scripts/pope_list_errors.py <path_to_*_samples_pope.jsonl> --max 30` (see `docs/ANALYSIS_POPE.md`).

**Upstream commits (recorded from `pip install git+https://…` on this machine — re-pin after fresh installs):**

- LLaVA-NeXT: `df179663ae8b83207df100a1f7af24caec633ff9`
- lmms-eval: `13fd645a33501d18a3abd345ac679a6973d27b58`

## Reproducibility Checklist

- [x] Fixed random seeds documented (defaults in lmms-eval: `random_seed=0`, `numpy/torch/fewshot=1234` — see Colab `*_results.json` → `config`)
- [ ] Exact training command saved (N/A if eval-only replication)
- [x] Exact evaluation command saved (`bash scripts/eval_pope.sh` / `eval_pope.ps1`; Colab used same env vars as README defaults)
- [x] Model checkpoint/source documented (`lmms-lab/llama3-llava-next-8b`)
- [x] Hardware and runtime documented (Colab GPU; ~3.5 h wall time in results JSON)
- [x] Logs and at least one full-run output stored (`pope_run_artifacts.zip` + paths in `docs/RESULTS_ARTIFACTS.md`)

## Citation

If you use external code snippets, cite the source in both code comments and this README as required by course policy.
