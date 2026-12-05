#!/usr/bin/env bash

set -euo pipefail

workspace=$(hyprctl -j activeworkspace)
workspace_id=$(jq -r '.id' <<< "$workspace")
current=$(jq -r '.tiledLayout' <<< "$workspace")
case "$current" in
    dwindle) next=master ;;
    master) next=monocle ;;
    monocle) next=scrolling ;;
    *) next=dwindle ;;
esac

hyprctl eval "hl.workspace_rule({ workspace = \"$workspace_id\", layout = \"$next\" })"
notify-send "Hyprland" "Workspace $workspace_id: $next"
