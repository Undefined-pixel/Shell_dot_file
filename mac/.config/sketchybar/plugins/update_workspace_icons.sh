#!/bin/bash
# Setzt die App-Icons aller Workspaces.
# Aufgerufen von sketchybarrc (Start) und AeroSpace (exec-on-workspace-change).

export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
ICON_MAP="$HOME/.config/sketchybar/plugins/icon_map_fn.sh"

for sid in $(aerospace list-workspaces --all); do
  icon_strip=""
  while read -r app; do
    [ -n "$app" ] && icon_strip+=" $("$ICON_MAP" "$app")"
  done < <(aerospace list-windows --workspace "$sid" --format "%{app-name}")

  [ -n "$icon_strip" ] && icon_strip=" $icon_strip"
  sketchybar --set space.$sid drawing=on label="$icon_strip"
done
