#!/usr/bin/env bash
# POPE evaluation via lmms-eval (official path per LLaVA-NeXT documentation).
# Prerequisites: pip install LLaVA-NeXT + lmms-eval; see docs/POPE_REPLICATION.md

set -euo pipefail

export CUDA_VISIBLE_DEVICES=${CUDA_VISIBLE_DEVICES:-0}

PROJECT_ROOT=${PROJECT_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}
STAMP=$(date +%Y%m%d_%H%M%S)
OUTPUT_ROOT=${OUTPUT_ROOT:-"$PROJECT_ROOT/results/pope_${STAMP}"}

# Default: 8B Llama-3 LLaVA-NeXT (matches LLaVA-NeXT quick-start docs). Override to match your paper row.
PRETRAINED=${PRETRAINED:-"lmms-lab/llama3-llava-next-8b"}
CONV_TEMPLATE=${CONV_TEMPLATE:-"llava_llama_3"}
NUM_PROCESSES=${NUM_PROCESSES:-1}

# Default None avoids flash-attn; set ATTN_IMPL=sdpa or flash_attention_2 if installed.
ATTN_IMPL=${ATTN_IMPL:-"sdpa"}

export WANDB_MODE=${WANDB_MODE:-disabled}

MODEL_ARGS="pretrained=${PRETRAINED},conv_template=${CONV_TEMPLATE},attn_implementation=${ATTN_IMPL}"

LIMIT_ARGS=()
if [[ -n "${LIMIT:-}" ]]; then
  echo "WARNING: LIMIT=${LIMIT} — smoke test only; do not use for reported pope_accuracy."
  LIMIT_ARGS=(--limit "${LIMIT}")
fi

mkdir -p "$OUTPUT_ROOT"

echo "POPE eval — output: $OUTPUT_ROOT"
echo "Model: $PRETRAINED | conv_template: $CONV_TEMPLATE | processes: $NUM_PROCESSES"

accelerate launch --num_processes="${NUM_PROCESSES}" \
  -m lmms_eval \
  --model llava \
  --model_args "${MODEL_ARGS}" \
  --tasks pope \
  --batch_size 1 \
  "${LIMIT_ARGS[@]}" \
  --log_samples \
  --log_samples_suffix "llava_next_pope_${STAMP}" \
  --output_path "$OUTPUT_ROOT" \
  2>&1 | tee "$OUTPUT_ROOT/pope_eval.log"

echo "Done. Main log: $OUTPUT_ROOT/pope_eval.log"
