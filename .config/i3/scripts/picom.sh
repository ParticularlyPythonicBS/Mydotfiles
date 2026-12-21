#!/usr/bin/env bash
# Cleanly restart picom compositor
# Uses GLX when NVIDIA userspace/kernel drivers match; falls back to xrender pre-reboot

if ! command -v picom >/dev/null 2>&1; then
    exit 0
fi

pkill -x picom 2>/dev/null || true
while pgrep -u "$UID" -x picom >/dev/null; do
    sleep 0.1
done

CONF="$HOME/.config/picom/picom.conf"

if command -v nvidia-smi >/dev/null 2>&1 && ! nvidia-smi >/dev/null 2>&1; then
    exec picom --config "$CONF" --backend xrender -b --log-file /tmp/picom.log
else
    exec picom --config "$CONF" -b --log-file /tmp/picom.log
fi
