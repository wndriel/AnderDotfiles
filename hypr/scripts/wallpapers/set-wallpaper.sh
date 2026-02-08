#!/bin/bash
set -eu

WALL_DIR="$HOME/wallpapers"

# Verifica se a pasta existe
if [ ! -d "$WALL_DIR" ]; then
    echo "Pasta de wallpapers não encontrada: $WALL_DIR"
    exit 1
fi

# Lista apenas nomes dos arquivos
FILE_LIST=$(find "$WALL_DIR" -type f \( -iname "*.png" -o -iname "*.jpg" \) -printf "%f\n")

# Menu wofi
SELECTED_FILE=$(echo "$FILE_LIST" | wofi --dmenu --prompt "Select wallpaper")

# Cancelado
[ -z "$SELECTED_FILE" ] && exit 1

WALL="$WALL_DIR/$SELECTED_FILE"

echo "Setting wallpaper: $SELECTED_FILE"

# Aplica wallpaper com swww

swww img "$WALL" \
    --transition-type none \
    --transition-fps 75 \
    --transition-duration 0.50

echo "Wallpaper set successfully"

# Pywal
if command -v wal >/dev/null 2>&1; then
    echo "Applying pywal colors..."
    wal -i "$WALL"
    "$HOME/.config/mako/update-colors.sh"
else
    echo "Pywal not installed, skipping"
fi
