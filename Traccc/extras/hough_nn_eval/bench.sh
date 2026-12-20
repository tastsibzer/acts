#!/usr/bin/env bash
set -euo pipefail

bin="$1/traccc_throughput_mt_cuda"; shift

run() {
  local name=$1; shift
  for _ in 1 2 3; do
    "$bin" --reco-stage=full --cpu-threads=1 --input-directory=odd/geant4_ttbar_mu200/ --input-events=50 --cold-run-events=5 --processed-events=50 "$@"
  done | awk -v n="$name" '/Event processing.*ms\/event/ {a[++k]=$(NF-3); s+=a[k]} END {printf "%-16s %7.2f %7.2f %7.2f | mean %7.2f\n", n, a[1], a[2], a[3], s/k}'
}

run default
for m in "$@"; do run "$(basename "$m" .onnx)" --useHough --nn_model_path="$m"; done
