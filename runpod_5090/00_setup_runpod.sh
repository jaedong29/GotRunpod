#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

python3 -m venv .venv
source .venv/bin/activate

python -m pip install --upgrade pip setuptools wheel

# For RTX 5090, use CUDA 12.8 wheels by default.
# Optional override:
#   TORCH_SPEC="torch==2.11.0 torchvision==0.26.0 torchaudio==2.11.0" bash runpod_5090/00_setup_runpod.sh
TORCH_INDEX_URL="${TORCH_INDEX_URL:-https://download.pytorch.org/whl/cu128}"
TORCH_SPEC="${TORCH_SPEC:-torch torchvision torchaudio}"

python -m pip install \
  --index-url "$TORCH_INDEX_URL" \
  --extra-index-url https://pypi.org/simple \
  ${TORCH_SPEC}

python -m pip install -r runpod_5090/requirements_runpod.txt

python - << 'PY'
import torch
print("torch:", torch.__version__)
print("cuda available:", torch.cuda.is_available())
print("cuda version:", torch.version.cuda)
if torch.cuda.is_available():
    print("device:", torch.cuda.get_device_name(0))
PY
