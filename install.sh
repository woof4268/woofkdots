#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Пакеты из официальных репозиториев Arch
PACMAN_PKGS=(
  hyprland waybar kitty thunar mako starship
  fish awww grim slurp hyprshot nwg-look
  polkit-kde-agent xdg-desktop-portal-hyprland qt5-wayland qt6-wayland
  network-manager-applet bluez bluez-utils
  pipewire pipewire-alsa pipewire-pulse pipewire-jack wireplumber
  ttf-jetbrains-mono-nerd ttf-nerd-fonts-symbols inter-font
  noto-fonts noto-fonts-cjk noto-fonts-emoji ttf-dejavu ttf-liberation
  papirus-icon-theme firefox htop wget git base-devel rofi cmatrix
)

# Пакеты из AUR
AUR_PKGS=(
  python-pywal
  waypaper
  wlogout
  visual-studio-code-bin
  ttf-google-sans
  lavat
  pipes.sh
)

echo "=== 1. pacman packages==="
sudo pacman -Syu --needed --noconfirm "${PACMAN_PKGS[@]}"

echo "=== 2. yay install ( for AUR) ==="
if ! command -v yay >/dev/null 2>&1; then
  git clone https://aur.archlinux.org/yay-bin.git /tmp/yay-bin
  (cd /tmp/yay-bin && makepkg -si --noconfirm)
  rm -rf /tmp/yay-bin
fi

echo "=== 3. AUR packages ==="
yay -S --needed --noconfirm "${AUR_PKGS[@]}"

echo "=== 4. copy configs ==="
mkdir -p "$HOME/.config" "$HOME/.cache/wal"
cp -r "$SCRIPT_DIR/config/"* "$HOME/.config/"

echo "=== 5. applying theme ==="
if [ -f "$SCRIPT_DIR/wallpaper.jpg" ]; then
  wal -i "$SCRIPT_DIR/wallpaper.jpg"
  cp "$HOME/.cache/wal/config" "$HOME/.config/mako/config" 2>/dev/null || true
fi

echo "you can reload now"
