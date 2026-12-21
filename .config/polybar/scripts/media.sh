#!/usr/bin/env bash
# Displays currently playing media via playerctl for Polybar (hides when idle)

if ! command -v playerctl >/dev/null 2>&1; then
    exit 0
fi

STATUS=$(playerctl status 2>/dev/null || true)
if [[ "$STATUS" != "Playing" && "$STATUS" != "Paused" ]]; then
    exit 0
fi

META=$(playerctl metadata --format '{{artist}} - {{title}}' 2>/dev/null || true)
META="${META# - }"
META="${META% - }"

if [[ -z "$META" ]]; then
    exit 0
fi

# Truncate long titles cleanly
if (( ${#META} > 45 )); then
    META="${META:0:44}…"
fi

if [[ "$STATUS" == "Playing" ]]; then
    printf "󰎈 %s\n" "$META"
else
    printf "󰏤 %s\n" "$META"
fi
