# Project Plan - LLaVA-NeXT Replication and Extension

## Scope

The project replicates a POPE evaluation result for a released LLaVA-NeXT checkpoint and adds a stratified robustness analysis.

## Replication

- **Benchmark:** POPE
- **Dataset:** `lmms-lab/POPE`
- **Toolkit:** `lmms-eval`
- **Model:** `lmms-lab/llama3-llava-next-8b`
- **Primary metric:** `pope_accuracy`
- **Result:** `0.8788`

The original Li et al. (2024) paper focuses on LLaVA-OneVision results and does not provide a POPE row for this exact Hugging Face checkpoint. The paper reports this as a comparability gap.

## Extension

The extension reports POPE accuracy by category:

- adversarial
- popular
- random

Implemented script:

```bash
python scripts/pope_stratified_report.py path/to/*_samples_pope.jsonl
```

Extension results:

| Category | Accuracy |
|---|---:|
| adversarial | 0.8673 |
| popular | 0.8813 |
| random | 0.8877 |
| overall | 0.8788 |

## Deliverables

- [x] Replication run and results
- [x] Stratified extension script
- [x] Error analysis notes
- [x] EMNLP/ACL-style paper source
- [ ] Public GitHub repository finalized
- [ ] Demo video recorded

## Notes

Artifacts are stored in `pope_run_artifacts.zip` and documented in `docs/RESULTS_ARTIFACTS.md`.
# Project Plan - LLaVA-NeXT Replication and Extension

## 1. Scope and Success Criteria

### Replication Objective

Reproduce one evaluation result from the LLaVA-NeXT / LLaVA-OneVision line under a documented setup.

**Locked benchmark:** POPE, evaluated with `lmms-eval` task `pope` and dataset `lmms-lab/POPE`.  
**Primary metric:** `pope_accuracy`.  
**Runbook:** `docs/POPE_REPLICATION.md`.  
**Scripts:** `scripts/eval_pope.sh`, `scripts/eval_pope.ps1`.

### Extension Objective

Add one non-trivial extension beyond a single aggregate score.

Implemented extension:

- **Stratified POPE robustness:** report accuracy separately for `adversarial`, `popular`, and `random` POPE categories using `scripts/pope_stratified_report.py`.

Optional future work:

- LoRA / QLoRA fine-tuning on non-POPE instruction data, followed by the same POPE evaluation protocol.

## 2. Rubric-Mapped Work Packages

### A. Replication Fidelity

- Define benchmark, metric, checkpoint, and evaluation command.
- Run the baseline evaluation.
- Report our result and explain comparability with the original paper.

### B. Extension Quality

- Motivate the extension.
- Define the implementation.
- Report extension results against the same baseline run.

### C. Paper Writing

- Use EMNLP / ACL format.
- Include required sections.
- Cite at least eight relevant works.
- Include author contribution and any syllabus-required integrity statement.

### D. Analysis Depth

- Include qualitative error examples.
- Report where the model fails.
- Include stratified POPE analysis.

### E. Code Quality and Repo

- Provide clear README and runnable scripts.
- Keep environment setup reproducible.
- Store logs and artifacts from at least one full run.

## 3. Timeline

### Week 1 - Setup and Baseline

- Set up environment.
- Install LLaVA-NeXT and `lmms-eval`.
- Run POPE evaluation and archive outputs.

### Week 2 - Analysis and Extension

- Run error analysis.
- Implement stratified POPE reporting.
- Document extension results.

### Week 3 - Finalization

- Finish paper.
- Clean repository.
- Record demo video.
- Push public GitHub repository.

## 4. Experiment Tracking Template

For each run, log:

- date/time,
- git commit hash,
- command used,
- dataset and split,
- GPU and runtime,
- key hyperparameters,
- final metrics,
- notes about failures or anomalies.

## 5. Deliverable Checklist

- [x] EMNLP-format paper draft includes required sections
- [x] Related work has at least eight references
- [x] Replication result table included
- [x] Extension and future-work section included
- [x] Stratified extension script included
- [ ] Public GitHub repository finalized
- [ ] Demo video recorded and uploaded
