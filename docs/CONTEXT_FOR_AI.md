# Context for new AI / Cursor chats

**Start here in a new chat:** `@docs/CONTEXT_FOR_AI.md` (or paste: “Read `docs/CONTEXT_FOR_AI.md` first.”)

Cursor agents do **not** remember other folders or old threads. This file is the handoff.

## Course

- **Class:** Advanced NLP — final project = **research replication + extension**, EMNLP-style paper, public GitHub, demo video (see syllabus PDF).
- **Integrity:** Own experimental results; AI assistance allowed with disclosure; paper must be team-written and substantially revised if AI-drafted.

## Paper (locked)

- **Title:** LLaVA-NeXT / LLaVA-OneVision: Easy Visual Task Transfer  
- **Authors / year:** Li et al., **2024**  
- **arXiv:** https://arxiv.org/abs/2408.03326  
- **Code:** https://github.com/LLaVA-VL/LLaVA-NeXT  

## Replication scope (locked)

- **Benchmark:** **POPE** (easiest practical choice for the team).  
- **How we evaluate:** Official path from LLaVA-NeXT docs → **`lmms-eval`**, task **`pope`**, Hugging Face dataset **`lmms-lab/POPE`**.  
- **Primary metric:** **`pope_accuracy`** (also report F1 / yes-ratio if printed).  
- **Runbook:** `docs/POPE_REPLICATION.md`  
- **Scripts:** `scripts/eval_pope.sh` (Git Bash/WSL), `scripts/eval_pope.ps1` (PowerShell), `scripts/eval_baseline.sh` → delegates to POPE.

## Default eval model (override to match paper table)

- `PRETRAINED=lmms-lab/llama3-llava-next-8b`  
- `CONV_TEMPLATE=llava_llama_3`  
- `attn_implementation=sdpa` in scripts (no flash-attn; PyTorch SDPA).

## Extension direction (planned, not required to implement for write-up)

- **Suggested:** efficiency (LoRA/QLoRA) or robustness analysis on POPE splits — must be **more than hyperparameter tuning** per syllabus.

## Team / machine

- **Team:** Solo for now; syllabus says 2–3 — **confirm with instructor**.  
- **Hardware:** Laptop with **NVIDIA RTX**; user may work from a **local disk copy** of the repo to avoid OneDrive sync issues (GPU works on any drive letter if BitLocker is unlocked).

## Repo layout (important files)

- `README.md` — setup, POPE workflow, results table  
- `PROJECT_PLAN.md` — rubric mapping, timeline  
- `docs/POPE_REPLICATION.md` — POPE + lmms-eval details  
- `scripts/train_baseline.sh` — training template (optional if eval-only replication)  

## Next actions for the student

1. Copy whole repo to **local non-OneDrive path**; open **that** folder in Cursor.  
2. New venv in new path; `pip install` per `README.md`.  
3. `huggingface-cli login` if needed for `lmms-lab/POPE`.  
4. Run `.\scripts\eval_pope.ps1` (or bash script); save logs under `results/`.  
5. Fill README results table: paper number vs **`pope_accuracy`**; cite exact table from Li et al. PDF.  
6. Pin LLaVA-NeXT git commit in README when cloning `third_party/LLaVA-NeXT`.

## Update this file

When you change benchmark, model, or team rules, edit **this file** so the next chat stays aligned.
