#!/usr/bin/env bash
# Dual-monitor wallpaper setter for i3 (DP-2 horizontal + DP-4 vertical)
# Usage: wallpaper.sh [horizontal_path] [vertical_path]

set -euo pipefail

WP_H="${1:-$HOME/wallpapers/wp_h.jpg}"
WP_V="${2:-$HOME/wallpapers/wp_v.jpg}"
FALLBACK="$HOME/Pictures/WP.jpg"

if ! command -v feh >/dev/null 2>&1; then
    exit 0
fi

if [[ -f "$WP_H" && -f "$WP_V" ]]; then
    # Screen 0 = DP-2 (horizontal primary), Screen 1 = DP-4 (vertical right)
    feh --no-fehbg --bg-fill "$WP_H" "$WP_V"
elif [[ -f "$WP_H" ]]; then
    feh --no-fehbg --bg-fill "$WP_H"
elif [[ -f "$FALLBACK" ]]; then
    feh --no-fehbg --bg-fill "$FALLBACK"
fi

# Refresh cached dual-monitor lockscreen image in the background if wallpapers changed
if [[ -x "$HOME/.config/i3/scripts/build-lockscreen.sh" ]]; then
    "$HOME/.config/i3/scripts/build-lockscreen.sh" >/dev/null 2>&1 &
fi
