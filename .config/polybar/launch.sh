#!/usr/bin/env bash
# Dual-bar multi-monitor Polybar launcher
# - Primary monitor: primary-top + primary-bottom
# - Secondary monitor(s): secondary-top

set -euo pipefail

# Terminate already running bar instances
polybar-msg cmd quit 2>/dev/null || true
pkill -x polybar 2>/dev/null || true
while pgrep -u "$UID" -x polybar >/dev/null; do
    sleep 0.1
done

# Dynamically locate AMD CPU temperature sensor (k10temp)
HWMON_PATH=""
for d in /sys/class/hwmon/hwmon*; do
    if [[ -r "$d/name" ]] && grep -q "k10temp" "$d/name"; then
        if [[ -r "$d/temp1_input" ]]; then
            HWMON_PATH="$d/temp1_input"
            break
        fi
    fi
done
export HWMON_PATH="${HWMON_PATH:-/sys/class/hwmon/hwmon2/temp1_input}"

# Dynamically locate wired interface
ETH_IFACE=$(ip -o link show | awk -F': ' '$2 ~ /^(en|eth)/ {print $2; exit}')
export ETH_IFACE="${ETH_IFACE:-enp34s0}"

PRIMARY=$(xrandr --query | awk '/ connected primary/{print $1; exit}')
if [[ -z "$PRIMARY" ]]; then
    PRIMARY=$(xrandr --query | awk '/ connected/{print $1; exit}')
fi

for m in $(xrandr --query | awk '/ connected/{print $1}'); do
    if [[ "$m" == "$PRIMARY" ]]; then
        MONITOR="$m" nohup polybar --reload primary-top -c "$HOME/.config/polybar/config.ini" </dev/null >/tmp/polybar-"$m"-top.log 2>&1 &
        disown
        MONITOR="$m" nohup polybar --reload primary-bottom -c "$HOME/.config/polybar/config.ini" </dev/null >/tmp/polybar-"$m"-bottom.log 2>&1 &
        disown
    else
        MONITOR="$m" nohup polybar --reload secondary-top -c "$HOME/.config/polybar/config.ini" </dev/null >/tmp/polybar-"$m"-top.log 2>&1 &
        disown
    fi
done
