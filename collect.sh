#!/usr/bin/env bash
set -e

GREEN="\e[32m"
YELLOW="\e[33m"
RED="\e[31m"
RESET="\e[0m"

echo -e "${GREEN}=== Coletor de Dotfiles (Hyprland - Arch) ===${RESET}"

# Verifica se está na pasta correta
if [ ! -d "$HOME/dotfiles" ]; then
  echo -e "${RED}Erro: rode este script dentro de ~/dotfiles${RESET}"
  exit 1
fi

cd "$HOME/dotfiles"

echo -e "${YELLOW}Criando estrutura de pastas...${RESET}"

DIRS=(
  hypr
  waybar
  wofi
  kitty
  btop
  cava
  nvim
  swaync
  wlogout
  nwg-look
  qt5ct
  qt6ct
)

for d in "${DIRS[@]}"; do
  mkdir -p "$HOME/dotfiles/$d"
done

echo -e "${YELLOW}Fazendo backup local anterior (se existir)...${RESET}"

BACKUP_DIR="$HOME/dotfiles/_backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

for d in "${DIRS[@]}"; do
	  if [ -d "$HOME/dotfiles/$d" ] && [ "$(ls -A "$HOME/dotfiles/$d" 2>/dev/null)" ]; then
    mv "$HOME/dotfiles/$d" "$BACKUP_DIR/"
    mkdir -p "$HOME/dotfiles/$d"
  fi
done

echo -e "${YELLOW}Coletando suas configurações atuais...${RESET}"

# Função para copiar se existir
copy_if_exists() {
  SRC="$1"
  DEST="$2"

  if [ -e "$SRC" ]; then
    cp -r "$SRC" "$DEST"
    echo -e "${GREEN}✔ Copiado:${RESET} $SRC"
  else
    echo -e "${RED}✖ Não encontrado:${RESET} $SRC"
  fi
}

copy_if_exists "$HOME/.config/hypr"      "$HOME/dotfiles/"
copy_if_exists "$HOME/.config/waybar"    "$HOME/dotfiles/"
copy_if_exists "$HOME/.config/wofi"      "$HOME/dotfiles/"
copy_if_exists "$HOME/.config/kitty"     "$HOME/dotfiles/"
copy_if_exists "$HOME/.config/btop"      "$HOME/dotfiles/"
copy_if_exists "$HOME/.config/cava"      "$HOME/dotfiles/"
copy_if_exists "$HOME/.config/nvim"      "$HOME/dotfiles/"
copy_if_exists "$HOME/.config/swaync"    "$HOME/dotfiles/"
copy_if_exists "$HOME/.config/wlogout"   "$HOME/dotfiles/"
copy_if_exists "$HOME/.config/nwg-look"  "$HOME/dotfiles/"
copy_if_exists "$HOME/.config/qt5ct"     "$HOME/dotfiles/"
copy_if_exists "$HOME/.config/qt6ct"     "$HOME/dotfiles/"

# Arquivos soltos importantes
copy_if_exists "$HOME/.config/starship.toml" "$HOME/dotfiles/starship.toml"
copy_if_exists "$HOME/.config/MangoHud.conf" "$HOME/dotfiles/MangoHud.conf"

echo -e "${GREEN}========================================${RESET}"
echo -e "${GREEN}Coleta finalizada! 🚀${RESET}"
echo -e "${YELLOW}Se houve backup, ele está em:${RESET} $BACKUP_DIR"
echo -e "${GREEN}Agora suas dotfiles estão prontas para Git.${RESET}"
