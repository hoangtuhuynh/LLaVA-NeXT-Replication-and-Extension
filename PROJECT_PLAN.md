# Project Plan - LLaVA-NeXT Replication & Extension

## 1) Scope and Success Criteria

### Replication Objective

Reproduce one core result from LLaVA-NeXT / LLaVA-OneVision on a selected benchmark split using the public training and evaluation recipe, with transparent reporting of any result gap due to compute/data constraints.

**Locked benchmark:** **POPE** (object hallucination probe), evaluated with **`lmms-eval`** task `pope` and dataset `lmms-lab/POPE`, following [LLaVA-NeXT evaluation docs](https://github.com/LLaVA-VL/LLaVA-NeXT/blob/main/docs/LLaVA-NeXT.md). **Primary metric:** **`pope_accuracy`** (report F1 / yes-ratio if useful). Runbook: `docs/POPE_REPLICATION.md`, scripts: `scripts/eval_pope.sh` or `scripts/eval_pope.ps1`.

### Extension Objective

Propose (and optionally implement) one meaningful extension beyond hyperparameter tuning.

Recommended primary extension for this project:

- **Efficiency-focused extension:** parameter-efficient fine-tuning (for example, LoRA/QLoRA) and/or reduced visual token strategy to improve performance-per-FLOP.

## 2) Rubric-Mapped Work Packages

### A. Replication Fidelity (15 pts)

- Pin exact code commit used from official repository.
- Define benchmark, metric, and preprocessing pipeline.
- Run baseline train/eval with fixed seeds.
- Report original vs reproduced numbers with gap analysis.

### B. Extension Plan Quality (20 pts)

- Clearly motivate extension with expected trade-offs.
- Define implementation design and measurable hypothesis.
- Specify evaluation protocol and acceptance criteria.
- If implemented, compare against baseline with the same data split.

### C. Paper Writing (15 pts)

- Write in EMNLP format.
- Include all required sections and 8+ related-work citations.
- Add author contribution and any integrity / disclosure statements required by the syllabus.

### D. Analysis Depth (10 pts)

- Include at least one of: qualitative examples, failure analysis, ablation.
- Document where model fails (for example: OCR-heavy prompts, counting, tiny objects).

### E. Code Quality & Repo (10 pts)

- Public repository with clear README and runnable scripts.
- Clean imports, comments for non-obvious logic, reproducible environment.
- Store logs/sample outputs from at least one full run in `results/`.

## 3) Suggested Timeline

### Week 1 - Setup and Baseline

- Benchmark and metrics are fixed: **POPE** + **pope_accuracy** (see `docs/POPE_REPLICATION.md`).
- Set up environment: LLaVA-NeXT + lmms-eval + GPU drivers; pin upstream commit in README.
- Run smoke test (small `--limit` if lmms-eval supports it, or partial run) then full POPE eval; archive logs under `results/`.

### Week 2 - Analysis and Extension

- Perform error analysis on baseline outputs.
- Write extension plan with implementation sketch.
- Optionally implement extension prototype and run comparison.

### Week 3 - Finalization

- Complete EMNLP-format paper draft and figures/tables.
- Clean repository, verify run instructions from scratch.
- Record 5-10 minute demo video with shared narration.

## 4) Experiment Tracking Template

For each run, log:

- Date/time
- Git commit hash
- Command used
- Dataset version/split
- GPU and runtime
- Key hyperparameters
- Final metric(s)
- Notes about failures or anomalies

## 5) Deliverable Checklist

- [ ] EMNLP-format PDF includes all required sections
- [ ] Related work has at least 8 references
- [ ] Replication result table: paper vs ours
- [ ] Extension and future-work section is non-trivial
- [ ] Public GitHub repository with setup + run steps
- [ ] `results/` contains logs and sample outputs
- [ ] Demo video recorded and uploaded
- [ ] Syllabus-required integrity / disclosure (if any) added to paper
