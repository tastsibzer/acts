#!/usr/bin/env bash
set -euo pipefail

BIN="/build/acts3/bin/traccc_throughput_mt_cuda"
MODEL="/models/traccc/a255b_int8_acts.onnx"
OUT="ttbar_peaks.csv"
DATA="odd/geant4_ttbar_mu200/"
DIGI="geometries/odd/odd-digi-geometric-config.json"

"$BIN" \
  --reco-stage=seeding \
  --cpu-threads=1 \
  --cold-run-events=0 \
  --input-directory="$DATA" \
  --digitization-file="$DIGI" \
  --input-events=10 \
  --processed-events=10 \
  --useHough \
  --nn_model_path="$MODEL" \
  --peaks_output="$OUT"
