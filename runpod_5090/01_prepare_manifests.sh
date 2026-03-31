#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
source .venv/bin/activate

MUSDB_ROOT="${MUSDB_ROOT:-/workspace/datasets/musdb18hq}"
OUTPUT_DIR="${OUTPUT_DIR:-data/indices}"
VAL_RATIO="${VAL_RATIO:-0.2}"
SEED="${SEED:-7}"

python data/prepare_musdb_manifests.py \
  --musdb_root "$MUSDB_ROOT" \
  --output_dir "$OUTPUT_DIR" \
  --val_ratio "$VAL_RATIO" \
  --seed "$SEED"
