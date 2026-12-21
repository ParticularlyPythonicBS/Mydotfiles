#!/usr/bin/env bash
# Installs the Catppuccin Mocha SDDM theme, dual-monitor Xsetup, and /etc/sddm.conf.d/10-desktop.conf
# Run with: sudo ~/.config/sddm/install.sh

set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
    echo "Please run as root: sudo $0" >&2
    exit 1
fi

REAL_USER="${SUDO_USER:-anil}"
REAL_HOME=$(getent passwd "$REAL_USER" | cut -d: -f6)
THEME_SRC="$REAL_HOME/.config/sddm/catppuccin-mocha"
THEME_DST="/usr/share/sddm/themes/catppuccin-mocha"

mkdir -p "$THEME_DST" /etc/sddm.conf.d
cp -a "$THEME_SRC/." "$THEME_DST/"

if [[ -f "$REAL_HOME/wallpapers/wp_h.jpg" ]]; then
    cp -f "$REAL_HOME/wallpapers/wp_h.jpg" "$THEME_DST/background.jpg"
fi
if [[ -f "$REAL_HOME/wallpapers/wp_v.jpg" ]]; then
    cp -f "$REAL_HOME/wallpapers/wp_v.jpg" "$THEME_DST/background_v.jpg"
fi
chmod -R a+rX "$THEME_DST"

cat > /etc/sddm.conf.d/10-desktop.conf <<'EOF'
[Theme]
Current=catppuccin-mocha
CursorTheme=Adwaita
CursorSize=24
Font=JetBrainsMono Nerd Font

[General]
Numlock=on
DisplayServer=x11

[X11]
DisplayCommand=/usr/share/sddm/scripts/Xsetup
EOF

cat > /usr/share/sddm/scripts/Xsetup <<'EOF'
#!/bin/sh
# Xsetup - configure dual 1440p monitors before SDDM login dialog appears
if xrandr --query | grep -q "^DP-2 connected" && xrandr --query | grep -q "^DP-4 connected"; then
    xrandr \
        --output DP-2 --primary --mode 2560x1440 --rate 164.83 --pos 0x800 --rotate normal \
        --output DP-4 --mode 2560x1440 --rate 180.00 --pos 2560x0 --rotate right
fi
EOF
chmod +x /usr/share/sddm/scripts/Xsetup

echo "SDDM Catppuccin Mocha theme & dual-monitor Xsetup installed successfully."
