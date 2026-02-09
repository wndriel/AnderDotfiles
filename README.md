#  My Dotfiles — Arch Linux + Hyprland

Hi, I am **Hocks**, and my name is **Andriel**. I am currently learning **Linux and coding**, exploring how systems work, how software is built, and how I can shape my own digital environment. I enjoy experimenting, breaking things, fixing them, and gradually improving my skills.

I use **Arch Linux** with **Hyprland** as my main setup. I like customizing my system, automating tasks, and refining my workflow to be both efficient and visually pleasing. For me, Linux is not just an operating system — it is a space to learn, create, and express myself through technology.

These are my personal **dotfiles**, focused on **minimalism and practicality**. My goal is to keep my environment clean, fast, and intuitive, avoiding unnecessary clutter while still having the tools I need. My setup is constantly evolving as I learn more about Linux, scripting, and system customization.

This repository serves as both a **backup of my configurations** and a **record of my journey** in the open-source world. Feel free to explore, take inspiration, or adapt anything you find here to your own setup.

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
