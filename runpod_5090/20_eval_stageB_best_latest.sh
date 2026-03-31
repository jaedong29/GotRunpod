#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
source .venv/bin/activate

RUN_NAME="${RUN_NAME:-}"
SPLIT="${SPLIT:-val}" # val or test

if [[ -z "$RUN_NAME" ]]; then
  echo "Usage: RUN_NAME=<stageB_run_name> [SPLIT=val|test] bash runpod_5090/20_eval_stageB_best_latest.sh"
  exit 1
fi

CKPT_DIR="experiments/stageB/${RUN_NAME}/checkpoints"

for WHICH in best latest; do
  CKPT_PATH="${CKPT_DIR}/${WHICH}.pt"
  if [[ ! -f "$CKPT_PATH" ]]; then
    echo "[Skip] Not found: $CKPT_PATH"
    continue
  fi
  echo "[Eval] ${WHICH}: $CKPT_PATH"
  python scripts/evaluate_stageB.py \
    --checkpoint "$CKPT_PATH" \
    --split "$SPLIT" \
    --prefer_checkpoint_config true
done
