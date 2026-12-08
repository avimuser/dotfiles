#!/usr/bin/env bash

set -euo pipefail

sudo cachyos-rate-mirrors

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

    gram
    base-devel
    stow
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

gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
mkdir -p ~/Pictures/
curl https://www.nasa.gov/wp-content/uploads/2026/10/55604475252-31d25bf2e0-o.jpg -o ~/Pictures/wallpaper.png
mkdir -p ~/.config
stow . -t ~/.config
