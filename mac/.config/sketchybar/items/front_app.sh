#!/bin/bash
# Wird von sketchybarrc gesourct (FONT, PLUGIN_DIR, Farben kommen von dort)

front_app=(
  display=all
  label.font="$FONT:Black:12.0"
  icon.background.drawing=off
  background.drawing=on
  background.color=$ITEM_BG
  background.border_width=1
  background.border_color=$ITEM_BORDER
  background.corner_radius=5
  padding_left=8
  padding_right=8
  script="$PLUGIN_DIR/front_app.sh"
  click_script="open -a 'Mission Control'"
)

sketchybar --add item front_app left \
  --set front_app "${front_app[@]}" \
  --subscribe front_app front_app_switched
