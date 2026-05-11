#!/usr/bin/env bash
set -euo pipefail

# Baseline replication template for LLaVA-NeXT.
# Update all TODO variables before running.

export CUDA_VISIBLE_DEVICES=${CUDA_VISIBLE_DEVICES:-0}
export PYTHONHASHSEED=${PYTHONHASHSEED:-42}

# TODO: Set these paths for your environment.
PROJECT_ROOT=${PROJECT_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}
DATA_ROOT=${DATA_ROOT:-"/path/to/data"}
OUTPUT_ROOT=${OUTPUT_ROOT:-"$PROJECT_ROOT/results/baseline_run_01"}
BASE_MODEL=${BASE_MODEL:-"llava-hf/llava-v1.6-vicuna-7b-hf"}

mkdir -p "$OUTPUT_ROOT"

echo "Starting baseline training..."
echo "Project root: $PROJECT_ROOT"
echo "Data root: $DATA_ROOT"
echo "Output root: $OUTPUT_ROOT"
echo "Base model: $BASE_MODEL"

# TODO: Replace this command with the exact official LLaVA-NeXT training entrypoint
# and arguments chosen for your replication scope.
python -m torch.distributed.run --nproc_per_node=1 -m llava.train.train \
  --model_name_or_path "$BASE_MODEL" \
  --data_path "$DATA_ROOT/train.json" \
  --image_folder "$DATA_ROOT/images" \
  --output_dir "$OUTPUT_ROOT/checkpoints" \
  --num_train_epochs 1 \
  --per_device_train_batch_size 1 \
  --gradient_accumulation_steps 8 \
  --learning_rate 2e-5 \
  --weight_decay 0.0 \
  --warmup_ratio 0.03 \
  --lr_scheduler_type cosine \
  --bf16 True \
  --tf32 True \
  --logging_steps 10 \
  --save_strategy steps \
  --save_steps 500 \
  --save_total_limit 1 \
  2>&1 | tee "$OUTPUT_ROOT/train.log"

echo "Training complete. Logs written to $OUTPUT_ROOT/train.log"
