#!/usr/bin/env bash
# Installs the Arch packages my dotfiles need. Safe to run twice.
set -eu

for package in i3 polybar alacritty rofi btop cava neovim vim fzf ripgrep fd ttf-jetbrains-mono-nerd; do
    # pacman -Qq exits non-zero when the package is missing.
    if pacman -Qq "$package" > /dev/null 2>&1; then
        echo "already installed: $package"
        continue
    fi

    sudo pacman -S --needed --noconfirm "$package"
done

# Without this the Nerd Font glyphs stay as boxes until you log in again.
fc-cache -fv
