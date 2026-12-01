#!/usr/bin/env bash
# Links the shared dotfiles (vim, neovim) into $HOME.
set -eu

scripts="$(cd "$(dirname "$0")" && pwd)"
shared="$(dirname "$scripts")/shared"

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

link "$shared/.vim" "$HOME/.vim"
link "$shared/.config/nvim" "$HOME/.config/nvim"
