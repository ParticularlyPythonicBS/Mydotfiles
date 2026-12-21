#!/usr/bin/env bash
# Cleanly restart picom compositor if installed

if ! command -v picom >/dev/null 2>&1; then
    exit 0
fi

pkill -x picom 2>/dev/null || true
while pgrep -u "$UID" -x picom >/dev/null; do
    sleep 0.1
done

exec picom --config "$HOME/.config/picom/picom.conf" -b
