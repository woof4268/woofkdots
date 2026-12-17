#!/usr/bin/env bash
set -e

echo "==> 1. Обновление системы и подключение nonfree-репозитория"
sudo xbps-install -Suy
sudo xbps-install -y void-repo-nonfree
sudo xbps-install -S

echo "==> 2. Установка основных пакетов (MangoWC + софт)"
sudo xbps-install -y \
  mangowc waybar inter nerd-fonts-jetbrains-mono kitty fish-shell starship \
  wlogout waypaper pywal rofi \
  dbus seatd pipewire wireplumber \
  nvidia \
  git curl unzip font-awesome

echo "==> 3. Настройка сервисов runit и прав"
sudo ln -sf /etc/sv/dbus /var/service/
sudo ln -sf /etc/sv/seatd /var/service/
sudo usermod -aG _seatd "$USER"

echo "==> 4. Установка шрифтов (Google Sans, если есть папка ./fonts)"
if [ -d "./fonts" ]; then
  mkdir -p "$HOME/.local/share/fonts/google-sans"
  cp -r ./fonts/* "$HOME/.local/share/fonts/google-sans/"
  fc-cache -fv
fi

echo "==> 5. Копирование конфигов"
mkdir -p "$HOME/.config"
for dir in mango rofi starship.toml waybar wal kitty fish wlogout waypaper; do
  if [ -d "./$dir" ]; then
    rm -rf "$HOME/.config/$dir"
    cp -r "./$dir" "$HOME/.config/"
  fi
done

echo "==> Готово! Перезайди в систему (или перезагрузись), чтобы применилась группа _seatd."

