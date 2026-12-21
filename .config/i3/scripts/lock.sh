#!/usr/bin/env bash
# Catppuccin Mocha screen lock wrapper (compatible with xss-lock --transfer-sleep-lock)

if ! command -v i3lock >/dev/null 2>&1; then
    notify-send -u normal "i3" "i3lock is not installed yet"
    exit 1
fi

# Pause media players before locking if playerctl is available
if command -v playerctl >/dev/null 2>&1; then
    playerctl pause 2>/dev/null || true
fi

exec i3lock --nofork --color=1e1e2e
