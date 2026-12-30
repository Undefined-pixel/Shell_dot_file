#!/bin/bash
# Zeigt die erste App des fokussierten Workspaces (oder "Desktop")

export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

if [ "$SENDER" = "front_app_switched" ]; then
  app=$(aerospace list-windows --workspace focused --format "%{app-name}" | head -1)
  sketchybar --set "$NAME" label="${app:-Desktop}"
fi
