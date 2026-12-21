#!/usr/bin/env bash
# Adapted from ParticularlyPythonicBS/Mydotfiles
# Swaps the active workspaces across connected monitors (requires jq)

set -euo pipefail

if ! command -v jq >/dev/null 2>&1; then
    notify-send -u normal "i3" "jq is required for display swap (install jq)"
    exit 1
fi

INITIAL_WORKSPACE=$(i3-msg -t get_workspaces | jq -r '.[] | select(.focused==true).name')

i3-msg -t get_outputs | jq -r '.[] | select(.active==true and .current_workspace != null) | "\(.name):\(.current_workspace)"' | \
while IFS=: read -r _name current_workspace; do
    i3-msg "workspace ${current_workspace}" >/dev/null
    i3-msg "move workspace to output right" >/dev/null
done

i3-msg "workspace ${INITIAL_WORKSPACE}" >/dev/null
