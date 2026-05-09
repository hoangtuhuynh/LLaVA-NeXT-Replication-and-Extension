# LLaVA-NeXT Replication and Extension (Advanced NLP Course Project)

This repository contains our final project for Advanced NLP:

- **Paper:** LLaVA-NeXT / LLaVA-OneVision: Easy Visual Task Transfer (Li et al., 2024)
- **Paper link:** https://arxiv.org/abs/2408.03326
- **Official code:** https://github.com/LLaVA-VL/LLaVA-NeXT

Our goal is to (1) replicate core results from the original work under our compute constraints, and (2) propose a meaningful extension aligned with course requirements.

## Team Members

- Add names here
- Add names here
- Add names here (optional)

## Repository Structure

- `scripts/` - Training and evaluation entrypoint scripts
- `docs/POPE_REPLICATION.md` - **Locked benchmark:** POPE via `lmms-eval` (per LLaVA-NeXT docs)
- `results/` - Logs, checkpoints metadata, and sample outputs from full runs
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
4. Override model to match the **exact row** you cite from Li et al. (2024), for example:
   - `export PRETRAINED=lmms-lab/llama3-llava-next-8b`
   - `export CONV_TEMPLATE=llava_llama_3`

Training (if required for your course scope) stays in `scripts/train_baseline.sh` as a template; many teams replicate **released checkpoints** on POPE first, then train if needed.

> Note: Default `attn_implementation=sdpa` avoids flash-attn. See `docs/POPE_REPLICATION.md` for pitfalls.

## Results Table (Fill During Experiments)

| Setting | Benchmark | Metric | Original Paper | Our Reproduction |
|---|---|---|---:|---:|
| Baseline (released ckpt) | POPE | pope_accuracy | *Table TBD from Li et al. 2024* | *after `eval_pope`* |
| Extension (if implemented) | POPE | pope_accuracy | N/A | *TBD* |

**Upstream commits (recorded from `pip install git+https://…` on this machine — re-pin after fresh installs):**

- LLaVA-NeXT: `df179663ae8b83207df100a1f7af24caec633ff9`
- lmms-eval: `13fd645a33501d18a3abd345ac679a6973d27b58`

## Reproducibility Checklist

- [ ] Fixed random seeds documented
- [ ] Exact training command saved
- [ ] Exact evaluation command saved
- [ ] Model checkpoint/source documented
- [ ] Hardware and runtime documented
- [ ] Logs and at least one full-run output stored in `results/`

## Citation

If you use external code snippets, cite the source in both code comments and this README as required by course policy.
