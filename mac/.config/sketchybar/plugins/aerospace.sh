#!/bin/bash
# Hebt den fokussierten Workspace hervor. Aufruf: aerospace.sh <workspace>

export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
source "$HOME/.config/sketchybar/colors.sh"

if [ "$1" = "$(aerospace list-workspaces --focused)" ]; then
  sketchybar --set space.$1 \
    background.drawing=on \
    background.color=$ACTIVE_BG \
    background.border_color=$ACTIVE_BORDER \
    background.border_width=1 \
    icon.color=$FG_ACTIVE \
    label.color=$FG_ACTIVE
else
  sketchybar --set space.$1 \
    background.drawing=off \
    background.color=$TRANSPARENT \
    background.border_width=0 \
    icon.color=$FG \
    label.color=$FG
fi
