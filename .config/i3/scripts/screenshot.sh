#!/usr/bin/env bash
# X11 screenshot helper using maim + xclip
# Usage: screenshot.sh [region|save|full]

set -euo pipefail

MODE="${1:-region}"
DIR="$HOME/Pictures/Screenshots"
mkdir -p "$DIR"
FILE="$DIR/screenshot-$(date +%Y-%m-%d_%H-%M-%S).png"

if ! command -v maim >/dev/null 2>&1 || ! command -v xclip >/dev/null 2>&1; then
    notify-send -u normal "Screenshot" "Install maim and xclip to take screenshots"
    exit 1
fi

case "$MODE" in
    region)
        if maim -s -u | xclip -selection clipboard -t image/png; then
            notify-send -t 2000 "Screenshot" "Selection copied to clipboard"
        fi
        ;;
    save)
        if maim -s -u "$FILE"; then
            xclip -selection clipboard -t image/png -i "$FILE"
            notify-send -t 2500 "Screenshot" "Saved to $FILE and copied to clipboard"
        fi
        ;;
    full)
        if maim -u "$FILE"; then
            xclip -selection clipboard -t image/png -i "$FILE"
            notify-send -t 2500 "Screenshot" "Full screen saved to $FILE and copied"
        fi
        ;;
    *)
        echo "Usage: $0 [region|save|full]" >&2
        exit 1
        ;;
esac
