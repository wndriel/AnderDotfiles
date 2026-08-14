#  My Dotfiles — Arch Linux + Hyprland
These are my personal dotfiles, focused on minimalism and practicality

This repository is just a backup of my configurations

---

##  My Stack

* **OS:** Arch Linux
* **WM:** Hyprland
* **Bar:** Waybar
* **Launcher:** Wofi
* **Terminal:** Kitty
* **Editor:** Neovim
* **Notifications:** SwayNC
* **Lockscreen:** Swaylock

---

##  Installation

```bash
git clone https://github.com/Hocksz/HocksDotfiles
cd HocksDotfiles
chmod +x install.sh
./install.sh
```

---

## Keybindings (Hyprland)

### Applications

* **SUPER + T** — Open terminal (kitty)
* **SUPER + D** — Open file manager (thunar)
* **SUPER + E** — Open launcher (wofi)
* **SUPER + RETURN** — Toggle floating terminal (pypr)
* **SUPER + G** — Toggle music (pypr)
* **SUPER + Y** — Toggle taskbar (pypr)

### Window management

* **SUPER + Q** — Close active window
* **SUPER + V** — Toggle floating
* **SUPER + P** — Pseudo tiling
* **SUPER + F** — Toggle split
* **SUPER + SPACE** — Toggle fullscreen
* **SUPER + ALT + SPACE** — Toggle fullscreen (alternative)

### Focus navigation

* **SUPER + Left/Right/Up/Down** — Move focus

### Window movement

* **ALT + Left/Right/Up/Down** — Move window

### Workspaces

* **SUPER + 1-0** — Switch to workspace 1–10
* **SUPER + SHIFT + 1-0** — Move window to workspace 1–10
* **SUPER + S** — Toggle special workspace (magic)
* **SUPER + SHIFT + S** — Move window to special workspace

### Media and volume

* **XF86AudioRaiseVolume** — Volume up
* **XF86AudioLowerVolume** — Volume down
* **XF86AudioMute** — Toggle mute
* **XF86AudioMicMute** — Toggle mic mute
* **XF86AudioNext** — Next track
* **XF86AudioPrev** — Previous track
* **XF86AudioPlay/Pause** — Play or pause

### Brightness

* **XF86MonBrightnessUp** — Increase brightness
* **XF86MonBrightnessDown** — Decrease brightness

### Screenshots

* **CTRL + Print** — Capture selected region
* **Print** — Capture active window
* **ALT + Print** — Capture current output

### System and utilities

* **SUPER + L** — Lock screen (hyprlock)
* **SUPER + M** — Exit Hyprland
* **ALT + TAB** — Open wlogout
* **ALT + W** — Run wallpaper script
* **ALT + A** — Refresh waybar
* **ALT + B** — Select waybar style
* **ALT + R** — Refresh swaync

### Mouse bindings

* **SUPER + Left Click** — Move window
* **SUPER + Right Click** — Resize window

## 📁 Repository Structure

```
dotfiles/
├── install.sh
├── collect.sh
├── README.md
├── .gitignore
├── wallpapers/
└── .config/
   ├── hypr/
   ├── waybar/
   ├── wofi/
   ├── kitty/
   ├── btop/
   ├── cava/
   ├── nvim/
   ├── swaync/
   ├── wlogout/
   ├── nwg-look/
   ├── qt5ct/
   └── qt6ct/
```

---
