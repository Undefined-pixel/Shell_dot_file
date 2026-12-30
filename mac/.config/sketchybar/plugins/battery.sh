#!/bin/bash

export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

BATT="$(pmset -g batt)"
PERCENTAGE="$(grep -Eo '[0-9]+%' <<<"$BATT" | cut -d% -f1)"

[ -z "$PERCENTAGE" ] && exit 0

case "$PERCENTAGE" in
  9[0-9]|100) ICON="" ;;
  [6-8][0-9]) ICON="" ;;
  [3-5][0-9]) ICON="" ;;
  [1-2][0-9]) ICON="" ;;
  *)          ICON="" ;;
esac

grep -q 'AC Power' <<<"$BATT" && ICON=""

sketchybar --set "$NAME" icon="$ICON" label="${PERCENTAGE}%"
