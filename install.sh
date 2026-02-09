#!/usr/bin/env bash
set -euo pipefail

CYAN="\e[36m"
MAGENTA="\e[35m"
GREEN="\e[32m"
YELLOW="\e[33m"
BLUE="\e[34m"
BOLD="\e[1m"
UNDERLINE="\e[4m"
RESET="\e[0m"

echo -e "${MAGENTA}${BOLD}==>${RESET} ${BOLD}Initializing Hocks Hyprland Dotfiles${RESET}"

echo -e "\n${CYAN}[ 01/05 ]${RESET} ${BOLD}Updating system packages...${RESET}"
sudo pacman -Syu --noconfirm

echo -e "${CYAN}[ 02/05 ]${RESET} ${BOLD}Installing core dependencies...${RESET}"

if ! command -v yay &>/dev/null; then
  echo -e "${YELLOW}>>${RESET} yay not found. Installing yay..."
  sudo pacman -S --noconfirm git base-devel
  tmpdir=$(mktemp -d)
  git clone https://aur.archlinux.org/yay.git "$tmpdir/yay"
  (cd "$tmpdir/yay" && makepkg -si --noconfirm)
  rm -rf "$tmpdir"
fi

sudo pacman -S --noconfirm \
  hyprland \
  waybar \
  wofi \
  kitty \
  neovim \
  git \
  fastfetch \
  btop \
  cava \
  hyprlock \
  hypridle \
  swaync \
  brightnessctl \
  pamixer \
  playerctl \
  pipewire pipewire-pulse wireplumber \
  xdg-desktop-portal-hyprland \
  xdg-desktop-portal-gtk \
  gamemode \
  mangohud \
  nwg-look \
  qt5ct qt6ct \
  pavucontrol \
  starship \
  thunar \
  xfce4-settings \
  wl-clipboard \
  grim slurp swappy \
  imagemagick \
  ttf-jetbrains-mono-nerd \
  noto-fonts \
  ttf-font-awesome \
  figlet \
  chafa

echo -e "${CYAN}[ AUR ]${RESET} Installing pywal-16..."
yay -S --noconfirm python-pywal-16

echo -e "${CYAN}[ AUR ]${RESET} Installing wlogout..."
yay -S --noconfirm wlogout

BACKUP_DIR="$HOME/.config_backup_$(date +%Y%m%d_%H%M%S)"

echo -e "\n${BLUE}${BOLD}[ BACKUP ]${RESET} Stashing existing configs at: ${UNDERLINE}$BACKUP_DIR${RESET}"
mkdir -p "$BACKUP_DIR"

if [ -d "$HOME/.config" ]; then
  mv "$HOME/.config" "$BACKUP_DIR/"
fi

echo -e "${BLUE}>>${RESET} System state preserved."

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "\n${YELLOW}${BOLD}[ DEPLOY ]${RESET} Applying new configurations to ${BOLD}~/.config/${RESET}"
cp -r "$REPO_DIR/.config" "$HOME/dotfile-test/"

echo -e "${GREEN}${BOLD}✔ Copied .config successfully${RESET}"

echo ""
figlet -f big "INSTALL COMPLETE"
echo ""

IMAGE="$REPO_DIR/Hocks.png"
TEMP_IMG="/tmp/hocks_chafa.png"


if ! command -v chafa >/dev/null 2>&1; then
  echo -e "${YELLOW}>>${RESET} chafa not found — installing..."
  sudo pacman -S --noconfirm chafa
fi

if [ -f "$IMAGE" ]; then
  magick "$IMAGE" -fuzz 12% -transparent black "$TEMP_IMG"
  chafa -f symbols --symbols braille -c none "$TEMP_IMG"
else
  echo -e "${YELLOW}>>${RESET} Image not found: $IMAGE${RESET}"
fi

echo ""
echo -e "${GREEN}${BOLD}✔ Everything is set up and ready to go.${RESET}"
echo -e "${GREEN}${BOLD}✔ Your Hyprland environment and dotfiles are properly installed.${RESET}"

echo -e "\n${MAGENTA}${BOLD}==> ACTION REQUIRED${RESET}"
echo -e "A system reboot is required to apply all changes."
echo -ne "${YELLOW}>>${RESET} Reboot now? (y/N): "
read -r choice

if [[ "$choice" =~ ^[Yy]$ ]]; then
    echo -e "${MAGENTA}Rebooting...${RESET}"
    systemctl reboot
else
    echo -e "${YELLOW}>> Please remember to reboot manually to apply everything.${RESET}"
fi

echo ""
echo -e "────────────────────────────────────────────────────────"
echo -e "  Thanks for installing ${BOLD}Hocks Dotfiles${RESET} -enjoy your new setup"
echo -e "  If you like my setup, starring the repo would mean a lot!"
echo -e "  ➤ github.com/Hocksz/HocksDotfiles"
echo -e "────────────────────────────────────────────────────────"
