#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
source .venv/bin/activate

RUN_NAME="${RUN_NAME:-stageB_runpod_long__mrstft005_ep40}"
MAX_EPOCHS="${MAX_EPOCHS:-40}"
RESUME_CHECKPOINT="${RESUME_CHECKPOINT:-}"

EXTRA_ARGS=()
if [[ -n "$RESUME_CHECKPOINT" ]]; then
  EXTRA_ARGS+=(--resume_checkpoint "$RESUME_CHECKPOINT")
fi

python scripts/train_stageB.py \
  --config configs/config_stageB_4stem.yaml \
  --run_name "$RUN_NAME" \
  "${EXTRA_ARGS[@]}" \
  --skip_sanity_gate \
  --override train.batch_size=2 \
  --override train.num_workers=0 \
  --override train.max_epochs="$MAX_EPOCHS" \
  --override train.eval_every_n_epochs=1 \
  --override train.lr=0.001 \
  --override sampling.train_samples_per_track=8 \
  --override sampling.active_target=vocals \
  --override sampling.active_sampling_prob=0.8 \
  --override sampling.random_crop_prob=0.2 \
  --override checkpoint.best_metric=val_wave_l1 \
  --override checkpoint.best_mode=min \
  --override loss.wave_l1_weight=1.0 \
  --override loss.mag_l1_weight=0.2 \
  --override loss.mrstft_weight=0.05
