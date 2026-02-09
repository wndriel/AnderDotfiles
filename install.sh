#!/usr/bin/env bash
set -e


GREEN="\e[32m"
YELLOW="\e[33m"
RED="\e[31m"
RESET="\e[0m"

echo -e "${GREEN}=== Instalador de Dotfiles - Hyprland (Arch) ===${RESET}"

# ==============================
# 1) ATUALIZAR SISTEMA
# ==============================
echo -e "${YELLOW}Atualizando sistema...${RESET}"
sudo pacman -Syu --noconfirm

# ==============================
# 2) INSTALAR PACOTES (BASEADO NO SEU SISTEMA)
# ==============================
echo -e "${YELLOW}Instalando pacotes essenciais...${RESET}"

sudo pacman -S --noconfirm \
  hyprland \
  waybar \
  wofi \
  kitty \
  alacritty \
  neovim \
  git \
  fastfetch \
  btop \
  cava \
  swaylock \
  swayidle \
  brightnessctl \
  pamixer \
  playerctl \
  xdg-desktop-portal-hyprland \
  gamemode \
  mangohud \
  nwg-look \
  qt5ct \
  qt6ct \
  pavucontrol \
  starship \
  thunar \
  xfce4-settings \
  wl-clipboard \
  grim \
  slurp \
  swappy \
  imagemagick \
  ttf-jetbrains-mono-nerd \
  noto-fonts \
  ttf-font-awesome

# ==============================
# 3) CRIAR BACKUP DAS CONFIGS ANTIGAS
# ==============================
BACKUP_DIR="$HOME/.config_backup_$(date +%Y%m%d_%H%M%S)"

echo -e "${YELLOW}Criando backup das configs antigas em: $BACKUP_DIR${RESET}"
mkdir -p "$BACKUP_DIR"

for dir in \
  hypr waybar wofi kitty btop cava nvim starship swaync wlogout MangoHud nwg-look qt5ct qt6ct
do
  if [ -d "$HOME/.config/$dir" ]; then
    mv "$HOME/.config/$dir" "$BACKUP_DIR/"
  fi
done

# ==============================
# 4) COPIAR SUAS DOTFILES
# ==============================
echo -e "${YELLOW}Copiando suas configurações...${RESET}"

mkdir -p ~/.config

cp -r hypr ~/.config/
cp -r waybar ~/.config/
cp -r wofi ~/.config/
cp -r kitty ~/.config/
cp -r btop ~/.config/
cp -r cava ~/.config/
cp -r nvim ~/.config/
cp starship.toml ~/.config/
cp -r swaync ~/.config/
cp -r wlogout ~/.config/
cp MangoHud.conf ~/.config/MangoHud.conf 2>/dev/null || true
cp -r nwg-look ~/.config/
cp -r qt5ct ~/.config/
cp -r qt6ct ~/.config/

# ==============================
# 5) FINALIZAÇÃO
# ==============================
echo -e "${GREEN}========================================${RESET}"
echo -e "${GREEN}Instalação concluída com sucesso! 🚀${RESET}"
echo -e "${YELLOW}Backup das configs antigas em:${RESET} $BACKUP_DIR"
echo -e "${GREEN}Reinicie o sistema para aplicar tudo.${RESET}"
