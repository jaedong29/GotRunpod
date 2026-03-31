#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
source .venv/bin/activate

RUN_NAME="${RUN_NAME:-}"
INPUT_WAV="${INPUT_WAV:-}"
OUTPUT_DIR="${OUTPUT_DIR:-./experiments/inference_runpod}"

if [[ -z "$RUN_NAME" || -z "$INPUT_WAV" ]]; then
  echo "Usage: RUN_NAME=<stageB_run_name> INPUT_WAV=<mixture.wav> [OUTPUT_DIR=./experiments/inference_runpod] bash runpod_5090/21_infer_stageB_best_latest.sh"
  exit 1
fi

CKPT_DIR="experiments/stageB/${RUN_NAME}/checkpoints"

for WHICH in best latest; do
  CKPT_PATH="${CKPT_DIR}/${WHICH}.pt"
  if [[ ! -f "$CKPT_PATH" ]]; then
    echo "[Skip] Not found: $CKPT_PATH"
    continue
  fi
  echo "[Infer] ${WHICH}: $CKPT_PATH"
  python scripts/infer_stageB.py \
    --checkpoint "$CKPT_PATH" \
    --input_wav "$INPUT_WAV" \
    --output_dir "$OUTPUT_DIR" \
    --prefer_checkpoint_config true
done
