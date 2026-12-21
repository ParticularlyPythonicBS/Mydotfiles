#!/usr/bin/env bash
# Queries NVIDIA GPU temperature and VRAM usage for Polybar (fails silently if NVML unavailable)

if ! command -v nvidia-smi >/dev/null 2>&1; then
    exit 0
fi

OUT=$(nvidia-smi --query-gpu=temperature.gpu,memory.used,memory.total --format=csv,noheader,nounits 2>/dev/null) || exit 0
if [[ -z "$OUT" ]]; then
    exit 0
fi

IFS=',' read -r TEMP USED TOTAL <<< "$OUT"
TEMP=$(echo "$TEMP" | tr -d ' ')
USED=$(echo "$USED" | tr -d ' ')
TOTAL=$(echo "$TOTAL" | tr -d ' ')

if [[ -n "$TEMP" && -n "$USED" && -n "$TOTAL" ]]; then
    printf "%.0f°C %s/%sM\n" "$TEMP" "$USED" "$TOTAL"
fi
