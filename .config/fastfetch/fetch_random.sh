#!/usr/bin/env bash

# Caminhos
IMG_DIR="$HOME/.config/fastfetch/images"
ASCII_DIR="$HOME/.config/fastfetch/ascii"
CONFIG_FILE="$HOME/.config/fastfetch/config.jsonc"

# Garante que o diretório existe
mkdir -p "$ASCII_DIR"

# Pega uma imagem aleatória
IMG_PATH=$(find "$IMG_DIR" -type f \( -name "*.jpg" -o -name "*.jpeg" -o -name "*.png" \) | shuf -n 1)

# Se não achou imagem, roda o fastfetch padrão e sai
if [ -z "$IMG_PATH" ]; then
    fastfetch --config "$CONFIG_FILE"
    exit 1
fi

IMG_NAME=$(basename "$IMG_PATH")
ASCII_PATH="$ASCII_DIR/${IMG_NAME}.txt"

# GERADOR: Se o arquivo não existe ou está vazio, gera agora
if [ ! -s "$ASCII_PATH" ]; then
    # --symbols braille: Força as bolinhas
   # Corrigido: din99d (sem o hífen) e forçando o formato de símbolos
chafa --symbols braille --format symbols -c full --size 50x25 --dither none --fg-only "$IMG_PATH" > "$ASCII_PATH"
fi

# EXECUÇÃO: Roda o fastfetch passando explicitamente o arquivo gerado
# O sleep 0.1 dá um fôlego minúsculo para o sistema de arquivos
sleep 0.1
fastfetch --logo "$ASCII_PATH" --config "$CONFIG_FILE"