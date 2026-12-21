# Arch + i3 Dotfiles (Catppuccin Mocha)

Tracked directly from `$HOME` via a bare Git repository (`~/Documents/dotfiles.git`) using the `gitdf` alias.

## Bootstrap on a Fresh Machine
```bash
git clone --bare https://github.com/ParticularlyPythonicBS/Mydotfiles.git "$HOME/Documents/dotfiles.git"
alias gitdf='git --git-dir=$HOME/Documents/dotfiles.git --work-tree=$HOME'
gitdf config --local status.showUntrackedFiles no
gitdf checkout
```

## Stack
- **Window Manager**: `i3-wm` (dual 1440p monitors: `DP-2` 165Hz horizontal primary + `DP-4` 180Hz vertical right)
- **Dual Status Bars**: `polybar`
  - Top (`DP-2` + `DP-4`): i3 workspaces, window title, PipeWire audio, date/time, system tray, power button
  - Bottom (`DP-2`): `playerctl` media controls, NVIDIA GPU temp/VRAM, CPU %, AMD `k10temp`, RAM %, disk free, Ethernet IP
- **Launcher & Menus**: `rofi` (app launcher, command runner, power menu)
- **Notifications**: `dunst`
- **Compositor**: `picom` (NVIDIA GLX + VSync + fullscreen unredirect)
- **Terminal & Shell**: `ghostty`, `zsh` (Oh My Zsh + `zsh-autosuggestions` + `zsh-syntax-highlighting`), `starship`, `eza`, `zoxide`, `fzf`, `thefuck`
- **Apps**: `google-chrome-stable`, `zen-browser`, `dolphin`, `neovim`

## Arch Packages
```bash
sudo pacman -S --needed \
  i3-wm polybar rofi dunst picom feh maim xclip xss-lock i3lock dex jq arandr xdotool \
  ghostty zsh starship eza zoxide fzf thefuck neovim github-cli \
  pipewire pipewire-pulse wireplumber pavucontrol playerctl polkit-kde-agent \
  ttf-jetbrains-mono-nerd ttf-iosevka-nerd ttf-firacode-nerd breeze-icons
```

## Wallpapers
Place horizontal and vertical wallpapers at `~/wallpapers/wp_h.jpg` and `~/wallpapers/wp_v.jpg` (applied automatically by `~/.config/i3/scripts/monitors.sh` -> `~/.config/i3/scripts/wallpaper.sh`).
