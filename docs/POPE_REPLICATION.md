# POPE replication (LLaVA-NeXT)

## Locked scope

- **Benchmark:** POPE (object hallucination; yes/no probing).
- **Toolkit:** [lmms-eval](https://github.com/EvolvingLMMs-Lab/lmms-eval) — this is what the [LLaVA-NeXT docs](https://github.com/LLaVA-VL/LLaVA-NeXT/blob/main/docs/LLaVA-NeXT.md) use for evaluation.
- **Task name:** `pope` (loads `lmms-lab/POPE` on Hugging Face).
- **Metrics (report primary + optional):** `pope_accuracy` (primary for comparison), plus `pope_f1_score`, precision, recall, yes ratio as printed by lmms-eval.

## Upstream code

1. Clone LLaVA-NeXT (pin the commit hash in the root `README.md`):

   ```bash
   git clone https://github.com/LLaVA-VL/LLaVA-NeXT.git third_party/LLaVA-NeXT
   cd third_party/LLaVA-NeXT
   git rev-parse HEAD
   ```

2. Install LLaVA-NeXT as in their README (typical pattern):

   ```bash
   pip install git+https://github.com/LLaVA-VL/LLaVA-NeXT.git
   ```

3. Install evaluation:

   ```bash
   pip install git+https://github.com/EvolvingLMMs-Lab/lmms-eval.git
   ```

4. Optional: `flash-attn` for speed. If you skip it, pass `attn_implementation=sdpa` (default in `eval_pope` scripts) or `eager`; **`None` is not accepted** by current `transformers` when loading LLaVA.

## Hugging Face dataset

POPE in lmms-eval uses **`lmms-lab/POPE`**. If the task requests a token, set:

```bash
export HF_TOKEN=your_read_token
```

(Or `huggingface-cli login`.)

## Run POPE

From the project root, after installing deps:

```bash
bash scripts/eval_pope.sh
```

Override defaults as needed:

```bash
export PRETRAINED=lmms-lab/llama3-llava-next-8b
export CONV_TEMPLATE=llava_llama_3
export NUM_PROCESSES=1
bash scripts/eval_pope.sh
```

Logs and samples go under `results/pope_<timestamp>/` (see script).

## Compare to Li et al. (2024)

Li et al. (2024) centers on **LLaVA-OneVision**; there is **no** POPE row in the PDF for **`lmms-lab/llama3-llava-next-8b`**. In the PDF, cite Li et al. for **method and task framing**, report **your** `lmms-eval` **`pope_accuracy`**, and add a short **comparability** paragraph (checkpoint ID, POPE split, toolkit versions)—see **`README.md` → “Replication gap / comparability”**. If you find an official POPE score for this HF model elsewhere, add it with a link; do not reuse a different backbone’s table cell.

## Windows + `pip install lmms-eval` (task YAMLs)

Some `pip`/wheel installs omit **extensionless** task include files (for example `_default_template_yaml`), which makes `lmms_eval` fail while indexing tasks **before** any model loads. If you see `FileNotFoundError` for `_default_template_*` under `.venv\Lib\site-packages\lmms_eval\tasks\`, fix it once by replacing that folder from a Git checkout:

```powershell
git clone --depth 1 https://github.com/EvolvingLMMs-Lab/lmms-eval.git $env:TEMP\lmms-eval-fix
robocopy $env:TEMP\lmms-eval-fix\lmms_eval\tasks .venv\Lib\site-packages\lmms_eval\tasks /E
```

Also pin **`transformers<5`** (for example `4.46.x`): LLaVA-NeXT currently errors on Transformers 5.x (`apply_chunking_to_forward`).

## GPU memory (VRAM)

The default checkpoint **`lmms-lab/llama3-llava-next-8b`** needs roughly **16GB+ VRAM** for typical fp16 inference with this stack. **8GB consumer GPUs often cannot load it** and will fail with CUDA OOM during model load.

**Practical options (pick one and document in your paper’s Replication section):**

- Run the same `eval_pope` command on a **machine with enough VRAM** (lab server, cloud GPU, etc.) and archive logs under `results/`.
- Keep **`PRETRAINED` / `CONV_TEMPLATE` aligned** with the HF release you report; if you must use a smaller variant for local debugging only, do **not** report those numbers as the main replication—use them only for pipeline checks (`LIMIT` smoke tests).

## Known pitfall

Some HF LLaVA setups produced **zero POPE accuracy** when generations were too long; if that happens, align generation settings with lmms-eval’s `pope` task (`max_new_tokens`, greedy decoding) and use a checkpoint/template pair recommended in LLaVA-NeXT docs.
