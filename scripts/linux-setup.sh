#!/usr/bin/env bash
# Links my Linux dotfiles into $HOME, then runs the shared setup.
set -eu

scripts="$(cd "$(dirname "$0")" && pwd)"
repo="$(dirname "$scripts")"
linux="$repo/linux"

link() {
    local src="$1"
    local target="$2"

    # Move real files out of the way, never delete your work.
    if [ -e "$target" ] && [ ! -L "$target" ]; then
        mv "$target" "$target.bak"
        echo "backed up $target -> $target.bak"
    fi

    mkdir -p "$(dirname "$target")"
    ln -sfn "$src" "$target"
    echo "linked $target -> $src"
}

mkdir -p "$HOME/.config"

# Files that sit directly in $HOME.
link "$linux/.bashrc" "$HOME/.bashrc"
link "$linux/.xinitrc" "$HOME/.xinitrc"

# App config folders.
for folder in alacritty btop cava i3 polybar rofi; do
    link "$linux/.config/$folder" "$HOME/.config/$folder"
done

# VSCodium: the shared settings, which have no Windows-only keys.
link "$repo/shared/vscodium/user/settings.json" "$HOME/.config/VSCodium/User/settings.json"

# Vim and neovim.
"$scripts/shared-setup.sh"
