#!/bin/bash
# volume_change liefert die Lautstärke in $INFO

export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

[ "$SENDER" = "volume_change" ] || exit 0

case "$INFO" in
  [6-9][0-9]|100)   ICON="󰕾" ;;
  [3-5][0-9])       ICON="󰖀" ;;
  [1-9]|[1-2][0-9]) ICON="󰕿" ;;
  *)                ICON="󰖁" ;;
esac

sketchybar --set "$NAME" icon="$ICON" label="$INFO%"
