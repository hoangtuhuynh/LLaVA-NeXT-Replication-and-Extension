# POPE Replication

## Scope

- **Benchmark:** POPE object hallucination evaluation
- **Toolkit:** `lmms-eval`
- **Task name:** `pope`
- **Dataset:** `lmms-lab/POPE`
- **Primary metric:** `pope_accuracy`
- **Secondary metrics:** `pope_f1_score`, precision, recall, yes ratio

## Upstream Code

Install LLaVA-NeXT:

```bash
pip install git+https://github.com/LLaVA-VL/LLaVA-NeXT.git
```

Install evaluation tooling:

```bash
pip install git+https://github.com/EvolvingLMMs-Lab/lmms-eval.git
```

Optional: clone the upstream repository to record a commit:

```bash
git clone https://github.com/LLaVA-VL/LLaVA-NeXT.git third_party/LLaVA-NeXT
cd third_party/LLaVA-NeXT
git rev-parse HEAD
```

## Hugging Face Access

The POPE task uses `lmms-lab/POPE`, which may require a Hugging Face token.

```bash
huggingface-cli login
```

## Run Evaluation

From the repository root:

```bash
bash scripts/eval_pope.sh
```

Windows PowerShell:

```powershell
.\scripts\eval_pope.ps1
```

Default configuration:

```bash
PRETRAINED=lmms-lab/llama3-llava-next-8b
CONV_TEMPLATE=llava_llama_3
ATTN_IMPL=sdpa
NUM_PROCESSES=1
```

Outputs are saved under:

```text
results/pope_<timestamp>/
```

## Comparison to Li et al. (2024)

Li et al. (2024) focuses on LLaVA-OneVision results and does not publish a POPE row for `lmms-lab/llama3-llava-next-8b`. The paper should therefore report:

- our `lmms-eval` POPE result for this released checkpoint,
- the evaluation configuration,
- a comparability note explaining that this checkpoint is not a direct table-row match to the paper.

## Windows and lmms-eval Task Files

Some installs may omit extensionless task include files under `lmms_eval/tasks`. If `lmms_eval` fails while indexing tasks with a missing `_default_template_*` file, replace the installed task directory from a fresh Git checkout:

```powershell
git clone --depth 1 https://github.com/EvolvingLMMs-Lab/lmms-eval.git $env:TEMP\lmms-eval-fix
robocopy $env:TEMP\lmms-eval-fix\lmms_eval\tasks .venv\Lib\site-packages\lmms_eval\tasks /E
```

Keep `transformers<5` for current LLaVA-NeXT compatibility.

## GPU Notes

The default checkpoint needs substantial VRAM for fp16 inference. If a local GPU is too small, run the same command on a larger GPU and archive the resulting JSON, JSONL, and log files.

## Known Pitfalls

- Use `attn_implementation=sdpa` or `eager`; `None` can fail with current `transformers`.
- Keep `PRETRAINED` and `CONV_TEMPLATE` aligned.
- Do not report smoke-test results with `LIMIT` as the final replication number.
