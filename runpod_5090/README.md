# Runpod (RTX 5090) Quick Start

This folder is a one-shot launcher pack for moving this project from local ROCm to Runpod NVIDIA training.

## 1) Clone and move into project

```bash
git clone <YOUR_REPO_URL>
cd music_separation_project
```

## 2) Put MUSDB18-HQ on Runpod

Expected default path:

```text
/workspace/datasets/musdb18hq
```

Folder structure:

```text
/workspace/datasets/musdb18hq/train
/workspace/datasets/musdb18hq/test
```

If your path differs, pass `MUSDB_ROOT=/your/path` when generating manifests.

## 3) Environment setup (venv + CUDA PyTorch)

```bash
bash runpod_5090/00_setup_runpod.sh
```

Notes:
- Default PyTorch channel is CUDA 12.8 wheels (`cu128`).
- If you want pinned torch versions:

```bash
TORCH_SPEC="torch==2.11.0 torchvision==0.26.0 torchaudio==2.11.0" bash runpod_5090/00_setup_runpod.sh
```

## 4) Build manifests for Runpod path

```bash
bash runpod_5090/01_prepare_manifests.sh
```

Optional custom path:

```bash
MUSDB_ROOT=/workspace/your_musdb_path bash runpod_5090/01_prepare_manifests.sh
```

## 5) Stage B long baseline (recommended first)

```bash
bash runpod_5090/10_train_stageB_long_base.sh
```

Optional:

```bash
RUN_NAME=stageB_runpod_long__base_ep60 MAX_EPOCHS=60 bash runpod_5090/10_train_stageB_long_base.sh
```

Resume example:

```bash
RUN_NAME=stageB_runpod_long__base_ep60 \
MAX_EPOCHS=80 \
RESUME_CHECKPOINT=./experiments/stageB/stageB_runpod_long__base_ep60/checkpoints/latest.pt \
bash runpod_5090/10_train_stageB_long_base.sh
```

## 6) Stage B long MR-STFT compare (single-variable test)

```bash
bash runpod_5090/11_train_stageB_long_mrstft005.sh
```

## 7) Evaluate best/latest

```bash
RUN_NAME=stageB_runpod_long__base_ep40 SPLIT=val bash runpod_5090/20_eval_stageB_best_latest.sh
```

## 8) Inference (best/latest)

```bash
RUN_NAME=stageB_runpod_long__base_ep40 \
INPUT_WAV="/workspace/datasets/musdb18hq/train/Artist - Track/mixture.wav" \
bash runpod_5090/21_infer_stageB_best_latest.sh
```

## Output locations

- Training runs: `./experiments/stageB/<run_name>/`
- Effective config: `./experiments/configs/<run_name>_effective.yaml`
- Eval outputs: `./experiments/evals/stageB/...`
- Inference outputs: `./experiments/inference_runpod/...`
