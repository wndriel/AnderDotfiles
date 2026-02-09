#!/usr/bin/env bash
set -e

GREEN="\e[32m"; YELLOW="\e[33m"; RED="\e[31m"; RESET="\e[0m"

echo -e "${GREEN}=== Instalador de Dotfiles - Hyprland (Arch) ===${RESET}"

# --- 1) ATUALIZAR SISTEMA ---
echo -e "${YELLOW}Atualizando sistema...${RESET}"
sudo pacman -Syu --noconfirm

# --- 2) INSTALAR PACOTES ---
echo -e "${YELLOW}Instalando pacotes essenciais...${RESET}"
sudo pacman -S --noconfirm \
  hyprland waybar wofi kitty alacritty neovim git fastfetch btop cava \
  swaylock swayidle brightnessctl pamixer playerctl \
  xdg-desktop-portal-hyprland gamemode mangohud nwg-look qt5ct qt6ct \
  pavucontrol starship thunar xfce4-settings wl-clipboard grim slurp \
  swappy imagemagick ttf-jetbrains-mono-nerd noto-fonts ttf-font-awesome

# --- 3) BACKUP DAS CONFIGS ANTIGAS ---
BACKUP_DIR="$HOME/.config_backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"
for dir in hypr waybar wofi kitty btop cava nvim starship swaync wlogout \
           nwg-look qt5ct qt6ct; do
  [ -d "$HOME/.config/$dir" ] && mv "$HOME/.config/$dir" "$BACKUP_DIR/"
done

# --- 4) COPIAR SUAS DOTFILES ---
# agora a origem é a pasta .config dentro do repositório
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.config" && pwd)"

echo -e "${YELLOW}Copiando suas configurações...${RESET}"
mkdir -p ~/.config

cp -r "$SCRIPT_DIR"/hypr               ~/.config/
cp -r "$SCRIPT_DIR"/waybar             ~/.config/
cp -r "$SCRIPT_DIR"/wofi               ~/.config/
cp -r "$SCRIPT_DIR"/kitty              ~/.config/
cp -r "$SCRIPT_DIR"/btop               ~/.config/
cp -r "$SCRIPT_DIR"/cava               ~/.config/
cp -r "$SCRIPT_DIR"/nvim               ~/.config/
cp -r "$SCRIPT_DIR"/swaync             ~/.config/
cp -r "$SCRIPT_DIR"/wlogout            ~/.config/
cp -r "$SCRIPT_DIR"/nwg-look           ~/.config/
cp -r "$SCRIPT_DIR"/qt5ct              ~/.config/
cp -r "$SCRIPT_DIR"/qt6ct              ~/.config/
cp    "$SCRIPT_DIR"/starship.toml      ~/.config/
cp    "$SCRIPT_DIR"/MangoHud.conf      ~/.config/ 2>/dev/null || true

# --- 5) FINALIZAÇÃO ---
echo -e "${GREEN}========================================${RESET}"
echo -e "${GREEN}Instalação concluída com sucesso! 🚀${RESET}"
echo -e "${YELLOW}Backup das configs antigas em:${RESET} $BACKUP_DIR"
echo -e "${GREEN}Reinicie o sistema para aplicar tudo.${RESET}"
