#!/usr/bin/env bash
# Catppuccin Mocha lockscreen wrapper (compatible with xss-lock --transfer-sleep-lock)
# - Pauses media and hides Dunst notifications while locked
# - Uses pre-rendered dual-monitor blurred moon wallpaper (~/.cache/i3lock/lockscreen.png)
# - Automatically uses rich Catppuccin Mocha clock/ring if i3lock-color is installed

set -euo pipefail

if ! command -v i3lock >/dev/null 2>&1; then
    notify-send -u normal "i3" "i3lock is not installed"
    exit 1
fi

# Prevent duplicate lock instances
if pgrep -u "$UID" -x i3lock >/dev/null 2>&1; then
    exit 0
fi

LOCK_IMG="$HOME/.cache/i3lock/lockscreen.png"
if [[ ! -f "$LOCK_IMG" && -x "$HOME/.config/i3/scripts/build-lockscreen.sh" ]]; then
    "$HOME/.config/i3/scripts/build-lockscreen.sh" || true
fi

# Pause media players
if command -v playerctl >/dev/null 2>&1; then
    playerctl pause 2>/dev/null || true
fi

# Pause notifications during lock for privacy, always resume on unlock
DUNST_WAS_PAUSED="false"
if command -v dunstctl >/dev/null 2>&1; then
    DUNST_WAS_PAUSED=$(dunstctl is-paused 2>/dev/null || echo "false")
    dunstctl set-paused true 2>/dev/null || true
fi

cleanup() {
    if [[ "$DUNST_WAS_PAUSED" == "false" ]] && command -v dunstctl >/dev/null 2>&1; then
        dunstctl set-paused false 2>/dev/null || true
    fi
}
trap cleanup EXIT

# Detect i3lock-color vs stock i3lock
if i3lock --version 2>&1 | grep -qiE 'Raymond Li|i3lock-color'; then
    IMG_ARGS=()
    [[ -f "$LOCK_IMG" ]] && IMG_ARGS=(--image="$LOCK_IMG")
    i3lock --nofork --ignore-empty-password --show-failed-attempts \
        --color=1e1e2e "${IMG_ARGS[@]}" \
        --inside-color=1e1e2ecc \
        --ring-color=45475aff \
        --line-uses-inside \
        --keyhl-color=b4befeff \
        --bshl-color=f38ba8ff \
        --separator-color=1e1e2eff \
        --insidever-color=1e1e2ecc \
        --ringver-color=89b4faff \
        --verif-color=cdd6f4ff \
        --insidewrong-color=1e1e2ecc \
        --ringwrong-color=f38ba8ff \
        --wrong-color=f38ba8ff \
        --verif-text="Verifying…" \
        --wrong-text="Wrong" \
        --noinput-text="" \
        --clock \
        --indicator \
        --time-str="%H:%M" \
        --date-str="%A, %b %d" \
        --time-color=cdd6f4ff \
        --date-color=a6adc8ff \
        --time-font="JetBrainsMono Nerd Font" \
        --date-font="JetBrainsMono Nerd Font" \
        --verif-font="JetBrainsMono Nerd Font" \
        --wrong-font="JetBrainsMono Nerd Font" \
        --time-size=44 \
        --date-size=16 \
        --radius=110 \
        --ring-width=7 \
        --screen=1
else
    if [[ -f "$LOCK_IMG" ]]; then
        i3lock --nofork --ignore-empty-password --show-failed-attempts --color=1e1e2e --image="$LOCK_IMG"
    else
        i3lock --nofork --ignore-empty-password --show-failed-attempts --color=1e1e2e
    fi
fi
