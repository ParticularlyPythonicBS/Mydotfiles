#!/usr/bin/env bash
# Dual-monitor layout mirrored from Hyprland config:
# - DP-2: 2560x1440 @ 164.83Hz, horizontal, primary (y-offset +800 to match DP-4 at -800)
# - DP-4: 2560x1440 @ 180.00Hz, rotated right (vertical), positioned right of DP-2

set -euo pipefail

if xrandr --query | grep -q "^DP-2 connected" && xrandr --query | grep -q "^DP-4 connected"; then
    xrandr \
        --output DP-2 --primary --mode 2560x1440 --rate 164.83 --pos 0x800 --rotate normal \
        --output DP-4 --mode 2560x1440 --rate 180.00 --pos 2560x0 --rotate right
elif xrandr --query | grep -q "^DP-2 connected"; then
    xrandr --output DP-2 --primary --mode 2560x1440 --rate 164.83 --pos 0x0 --rotate normal
elif xrandr --query | grep -q "^DP-4 connected"; then
    xrandr --output DP-4 --primary --mode 2560x1440 --rate 180.00 --pos 0x0 --rotate normal
fi

# Apply per-monitor wallpapers
"$HOME/.config/i3/scripts/wallpaper.sh"
