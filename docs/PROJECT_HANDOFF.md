# Project handoff (for collaborators)

Short context for anyone picking up this repository: scope, defaults, and where things live.

## Course scope

- **Class:** Advanced NLP — replication + extension, EMNLP-style paper, public GitHub, demo video (see course syllabus).
- **Integrity:** Experimental results must be your own; document setup and artifacts clearly.

## Paper under study

- **Title:** LLaVA-NeXT / LLaVA-OneVision: Easy Visual Task Transfer  
- **Authors / year:** Li et al., **2024**  
- **arXiv:** https://arxiv.org/abs/2408.03326  
- **Code:** https://github.com/LLaVA-VL/LLaVA-NeXT  

## Replication scope

- **Benchmark:** POPE  
- **Evaluation:** `lmms-eval`, task `pope`, dataset `lmms-lab/POPE`  
- **Primary metric:** `pope_accuracy`  
- **Runbook:** `docs/POPE_REPLICATION.md`  
- **Scripts:** `scripts/eval_pope.sh`, `scripts/eval_pope.ps1`, `scripts/eval_baseline.sh`

## Default model

- `PRETRAINED=lmms-lab/llama3-llava-next-8b`  
- `CONV_TEMPLATE=llava_llama_3`  
- `attn_implementation=sdpa`  

Li et al. (2024) does not publish a POPE row for this exact HF ID; see `README.md` for comparability notes.

## Extension in this repo

- Stratified POPE: `scripts/pope_stratified_report.py` — see `README.md` and `docs/EXTENSION_PLAN.md`.

## Team

- Hoang Tu Huynh, Thoa Nguyen  

## Useful paths

- `README.md` — setup, results, replication gap  
- `PROJECT_PLAN.md` — milestones  
- `docs/POPE_REPLICATION.md`, `docs/RESULTS_ARTIFACTS.md`, `docs/PHASE2_CHECKLIST.md`  

## Update this file

When benchmark, model, or team details change, update this file so collaborators stay aligned.
