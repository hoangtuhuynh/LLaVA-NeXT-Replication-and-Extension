# LLaVA-NeXT Replication and Extension

This repository contains an Advanced NLP course project on LLaVA-NeXT / LLaVA-OneVision:

- **Paper:** LLaVA-OneVision: Easy Visual Task Transfer (Li et al., 2024)
- **Paper link:** https://arxiv.org/abs/2408.03326
- **Official code:** https://github.com/LLaVA-VL/LLaVA-NeXT

The project evaluates a released LLaVA-NeXT checkpoint on POPE and adds a stratified robustness analysis over POPE categories.

## Team Members

- Hoang Tu Huynh
- Thoa Nguyen

## Repository Structure

- `scripts/` - evaluation and analysis scripts
- `scripts/eval_pope.sh` / `scripts/eval_pope.ps1` - POPE evaluation entrypoints
- `scripts/pope_list_errors.py` - prints incorrect POPE examples from lmms-eval sample logs
- `scripts/pope_stratified_report.py` - extension script for adversarial / popular / random POPE accuracy
- `docs/POPE_REPLICATION.md` - POPE evaluation setup and common pitfalls
- `docs/RESULTS_ARTIFACTS.md` - location and meaning of saved Colab artifacts
- `docs/ANALYSIS_POPE.md` - qualitative error analysis notes
- `docs/EXTENSION_PLAN.md` - implemented extension and optional LoRA follow-up
- `docs/PHASE2_CHECKLIST.md` - course deliverable checklist
- `docs/PROJECT_HANDOFF.md` - project context for collaborators
- `paper/main.tex` - EMNLP/ACL-style paper source
- `requirements.txt` - Python dependencies

## Environment Setup

1. Create and activate a virtual environment:

   ```powershell
   python -m venv .venv
   .\.venv\Scripts\Activate.ps1
   ```

   If PowerShell blocks activation, use:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\.venv\Scripts\Activate.ps1
   ```

2. Install dependencies:

   ```bash
   pip install --upgrade pip
   pip install -r requirements.txt
   ```

3. Install LLaVA-NeXT and lmms-eval:

   ```bash
   pip install git+https://github.com/LLaVA-VL/LLaVA-NeXT.git
   pip install git+https://github.com/EvolvingLMMs-Lab/lmms-eval.git
   ```

4. Log in to Hugging Face for POPE:

   ```bash
   huggingface-cli login
   ```

For RTX 50-series GPUs, stable PyTorch wheels may not support the device. A recent nightly CUDA wheel may be required:

```bash
pip install --upgrade --pre torch torchvision torchaudio --index-url https://download.pytorch.org/whl/nightly/cu128
```

## Baseline Replication: POPE

**Benchmark:** POPE object hallucination evaluation  
**Toolkit:** `lmms-eval`  
**Dataset:** `lmms-lab/POPE`  
**Primary metric:** `pope_accuracy`

Default model configuration:

- `PRETRAINED=lmms-lab/llama3-llava-next-8b`
- `CONV_TEMPLATE=llava_llama_3`
- `ATTN_IMPL=sdpa`

Run:

```bash
bash scripts/eval_pope.sh
```

or on Windows PowerShell:

```powershell
.\scripts\eval_pope.ps1
```

Outputs are written under `results/pope_<timestamp>/`.

## Results

| Setting | Benchmark | Metric | Original Paper | Our Reproduction |
|---|---|---|---|---:|
| Baseline (`lmms-lab/llama3-llava-next-8b`) | POPE | `pope_accuracy` | No direct POPE row for this exact HF checkpoint in Li et al. (2024) | **0.8788** |
| Same run | POPE | `pope_f1_score` | N/A | **0.8666** |

Full output from the completed Colab run is bundled in `pope_run_artifacts.zip`:

```text
results/pope_20260509_092547/lmms-lab__llama3-llava-next-8b/20260509_172606_results.json
results/pope_20260509_092547/lmms-lab__llama3-llava-next-8b/20260509_172606_samples_pope.jsonl
```

Total evaluation time was approximately 3.5 hours for 9,000 examples.

## Comparison to the Original Paper

Li et al. (2024) report LLaVA-OneVision results, but the PDF does not provide a POPE result for `lmms-lab/llama3-llava-next-8b`. We therefore report our result as a reproduction of the POPE evaluation protocol for this released checkpoint, and we describe the comparability gap in the paper:

- model checkpoint differs from the main model rows in the paper,
- toolkit and dependency versions can differ,
- decoding and conversation-template details affect reproducibility.

If an official POPE score for this exact checkpoint is identified later, it can be added as a separate comparison.

## Extension: Stratified POPE Robustness

The implemented extension reports POPE accuracy by dataset category. The script joins lmms-eval sample rows to the Hugging Face POPE metadata using `doc_id`.

Run:

```bash
python scripts/pope_stratified_report.py path/to/20260509_172606_samples_pope.jsonl
```

Results from the completed run:

| POPE category | Accuracy |
|---|---:|
| adversarial | **0.8673** |
| popular | **0.8813** |
| random | **0.8877** |
| overall | **0.8788** |

The adversarial split is the hardest, which is consistent with POPE's co-occurrence-bias design.

## Error Analysis

List incorrect examples:

```bash
python scripts/pope_list_errors.py path/to/20260509_172606_samples_pope.jsonl --max 30
```

The completed run produced 1,091 errors out of 9,000 examples.

## Upstream Commits

Recorded from the installed GitHub packages on the evaluation machine:

- LLaVA-NeXT: `df179663ae8b83207df100a1f7af24caec633ff9`
- lmms-eval: `13fd645a33501d18a3abd345ac679a6973d27b58`

## Reproducibility Checklist

- [x] Evaluation command saved
- [x] Model checkpoint documented
- [x] Runtime and hardware context documented
- [x] Full result JSON and per-example JSONL archived
- [x] Extension script included
- [x] Paper source included

## Citation

External code and tools are cited in the paper and documentation where relevant.
