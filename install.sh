#!/usr/bin/env bash

set -euo pipefail

cachyos-rate-mirrors

packages=(
    adwaita-fonts
    otf-cascadia-code
    noto-fonts

    emptty
    niri
    xwayland-satellite
    alacritty
    swaybg
    wl-clipboard
    wl-clip-persist
    vulkan-radeon

    pipewire
    pipewire-jack
    xdg-desktop-portal-gtk
    xdg-desktop-portal-gnome

    brightnessctl
    playerctl
    udiskie

    librewolf

    bluez
    bluetui

    git-credential-manager
    fish
    paru
    ripgrep
    man-db
)

sudo pacman -Syyu --needed --noconfirm ${packages[@]}
paru -S tofi --noconfirm

chsh -s /usr/bin/fish avimuser
sudo systemctl enable emptty
sudo systemctl enable bluetooth

sudo cp local.conf /etc/fonts/local.conf
sudo cp niri-portals.conf /usr/share/xdg-desktop-portal/niri-portals.conf

sudo pacman -Rdd nautilus --noconfirm
pacman -Qqtd | sudo pacman -Rns - --noconfirm

dconf write /org/gnome/desktop/interface/color-scheme '"prefer-dark"'
curl -O ~/Pictures/wallpaper.png https://w.wallhaven.cc/full/3q/wallhaven-3qg7kv.jpg
