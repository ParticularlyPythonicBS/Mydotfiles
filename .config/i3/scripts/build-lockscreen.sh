#!/usr/bin/env bash
# Builds a seamless dual-monitor (4000x2560) blurred lockscreen PNG from wp_h.jpg & wp_v.jpg
# Matches DP-2 (2560x1440 at 0,800) + DP-4 (1440x2560 at 2560,0)

set -euo pipefail

CACHE_DIR="$HOME/.cache/i3lock"
LOCK_IMG="$CACHE_DIR/lockscreen.png"
WP_H="$HOME/wallpapers/wp_h.jpg"
WP_V="$HOME/wallpapers/wp_v.jpg"

mkdir -p "$CACHE_DIR"

if ! command -v ffmpeg >/dev/null 2>&1; then
    exit 0
fi

# Skip rebuild if lockscreen image is newer than both wallpapers (unless --force)
if [[ "${1:-}" != "--force" && -f "$LOCK_IMG" ]]; then
    if [[ ( ! -f "$WP_H" || "$LOCK_IMG" -nt "$WP_H" ) && ( ! -f "$WP_V" || "$LOCK_IMG" -nt "$WP_V" ) ]]; then
        exit 0
    fi
fi

if [[ -f "$WP_H" && -f "$WP_V" ]]; then
    ffmpeg -y -loglevel error \
        -f lavfi -i color=c=0x1e1e2e:s=4000x2560:d=1 \
        -i "$WP_H" \
        -i "$WP_V" \
        -filter_complex "\
[1:v]scale=2560:1440:force_original_aspect_ratio=increase,crop=2560:1440,gblur=sigma=10,eq=brightness=-0.06[h];\
[2:v]scale=1440:2560:force_original_aspect_ratio=increase,crop=1440:2560,gblur=sigma=10,eq=brightness=-0.06[v];\
[0:v][h]overlay=0:800[tmp];\
[tmp][v]overlay=2560:0[out]" \
        -map "[out]" -frames:v 1 "$LOCK_IMG"
elif [[ -f "$WP_H" ]]; then
    ffmpeg -y -loglevel error \
        -i "$WP_H" \
        -vf "scale=2560:1440:force_original_aspect_ratio=increase,crop=2560:1440,gblur=sigma=10,eq=brightness=-0.06" \
        -frames:v 1 "$LOCK_IMG"
fi
