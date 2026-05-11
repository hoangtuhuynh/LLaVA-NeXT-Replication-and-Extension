# Phase 2 Finish Line

Use this checklist before submitting the paper, GitHub repository, and demo video.

## Completed

- [x] Full POPE evaluation completed on 9,000 examples.
- [x] Primary metric reported: `pope_accuracy = 0.8788`.
- [x] Secondary metric reported: `pope_f1_score = 0.8666`.
- [x] Results artifacts documented in `docs/RESULTS_ARTIFACTS.md`.
- [x] Paper comparison explains that Li et al. (2024) does not provide a POPE row for `lmms-lab/llama3-llava-next-8b`.
- [x] Stratified POPE extension implemented in `scripts/pope_stratified_report.py`.
- [x] Stratified results documented in `README.md` and `docs/EXTENSION_PLAN.md`.
- [x] Qualitative error analysis documented in `docs/ANALYSIS_POPE.md`.
- [x] Team names added to `README.md`.

## Remaining Submission Items

- [ ] Push final repository to public GitHub.
- [ ] Record 3-5 minute demo video.
- [ ] Submit final EMNLP/ACL-style PDF.
- [ ] Add final GitHub URL to the paper or submission form if required.

## Demo Video Outline

1. Show repository structure and README.
2. Show POPE result table.
3. Open the saved results JSON and point to `pope_accuracy`.
4. Show `scripts/pope_stratified_report.py`.
5. Show the stratified extension table.
6. Close with the GitHub URL.
# Phase 2 — finish line (rubric map)

Use this before you start the EMNLP PDF. Paper writing comes **after** these boxes are checked.

## Next steps to finish the project (do in this order)

1. **Names + repo hygiene** — Put **real team names** in `README.md`. Run `git status`; commit everything you want graded (no `.venv/`, no HF tokens). Optionally commit `pope_run_artifacts.zip` if the course allows (or upload to Drive and link in README).
2. **Public GitHub** — Create the repo, push, add the **URL** to your report cover page / submission form.
3. **Demo video (5–10 min)** — Suggested flow: show repo → `README` results table → open `20260509_172606_results.json` and read `pope_accuracy` → mention `pope_run_artifacts.zip` → 1–2 minutes on extension (stratified POPE in `docs/EXTENSION_PLAN.md`) → optional: run `pope_list_errors.py` on the jsonl from the zip.
4. **EMNLP-style PDF (last)** — Use the section map below; pull numbers only from your artifacts and cite Li et al. accurately.

### PDF section map (course table → your sources)

| Report section | What to include | Where it lives in the repo |
|----------------|-----------------|----------------------------|
| **Background** | LLaVA-NeXT / OneVision architecture & training at a high level (from Li et al.); why POPE matters | Read Li et al.; optional: `README.md` intro |
| **Replication** | `lmms-eval` + POPE setup; checkpoint `lmms-lab/llama3-llava-next-8b`; **your** `pope_accuracy` / F1; **vs original** = paper numbers for *their* models + explicit gap for *your* checkpoint | `README.md` (table + replication gap + instructor FAQ), `docs/RESULTS_ARTIFACTS.md`, `docs/POPE_REPLICATION.md`, zip / JSON |
| **Extension & future work** | LoRA/QLoRA plan, hypothesis, protocol, risks; say **plan-only** unless you trained | `docs/EXTENSION_PLAN.md` |
| **Conclusion** | Summarize POPE result + main limitation (comparability) + one future direction | Synthesize above |
| **Extras (syllabus)** | **8+** related-work cites; **author contributions**; **integrity / disclosure** per syllabus | Write in paper; align with `PROJECT_PLAN.md` |

## Replication fidelity (~15 pts)

- [x] Baseline POPE run completed (9000 effective samples; see `docs/RESULTS_ARTIFACTS.md`).
- [x] **Paper comparison:** **`README.md`** documents that Li et al. (2024) has **no POPE row** for `lmms-lab/llama3-llava-next-8b` (no direct table match).
- [x] **Gap paragraph** drafted — see **`README.md` → “Replication gap / comparability”** and **`docs/RESULTS_ARTIFACTS.md`**.

## Extension plan quality (~20 pts)

- [x] Read `docs/EXTENSION_PLAN.md` and pick **one** primary extension story for the paper — **Option B (stratified POPE)** implemented via `scripts/pope_stratified_report.py`; LoRA notes kept as optional bonus.
- [x] **Implemented extension:** stratified accuracies in **`README.md`** and **`docs/EXTENSION_PLAN.md`** (re-run script on your jsonl to verify).

## Analysis depth (~10 pts)

- [x] Qualitative / failure analysis using `*_samples_pope.jsonl` — see **`docs/ANALYSIS_POPE.md`** (baseline summary + example patterns).
- [x] Ran `python scripts/pope_list_errors.py` on `20260509_172606_samples_pope.jsonl` → **1091** errors / 9000 rows.

## Code quality & repo (~10 pts)

- [x] `README.md` has **real** team names, install, run instructions, **results table** with your number.
- [x] `requirements.txt` + LLaVA-NeXT + lmms-eval install lines in README (verify after any reinstall).
- [x] **No secrets** in git (no HF tokens). `pope_run_artifacts.zip` is small enough to keep locally; use Drive link if it grows.

## Deliverables (course PDF)

- [ ] Public GitHub link (submission day).
- [ ] Demo video (5–10 min): walkthrough + key number + (optional) extension.
- [ ] EMNLP-format PDF last — uses everything above.
