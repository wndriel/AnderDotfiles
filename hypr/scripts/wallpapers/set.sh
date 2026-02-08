#!/bin/bash
set -eu

WALL="$1"

[ -z "$WALL" ] && exit 1

echo "Setting $WALL as wallpaper"

swww img "$WALL" \
  --transition-type none \
  --transition-fps 75 \
  --transition-duration 0.35

# Pywal
if command -v wal >/dev/null 2>&1; then
    wal -i "$WALL"
fi
