#!/bin/bash

DOTFILES_CONFIGS="${DOTFILES:-$HOME/dotfiles}/.config"
XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"

# Does nothing if the link is already right, and fails if something else is in the way.
link() {
    local src="$DOTFILES_CONFIGS/$1"
    local dest="$XDG_CONFIG_HOME/$1"

    if [ ! -e "$src" ]; then
        echo "$src does not exist" >&2
        return 1
    fi

    if [ "$dest" -ef "$src" ]; then
        return 0
    fi

    if [ -e "$dest" ] || [ -L "$dest" ]; then
        echo "$dest is in the way, not linking $src" >&2
        return 1
    fi

    # Without the directory, ln would make ~/.config itself the link.
    mkdir -p "$XDG_CONFIG_HOME" && ln -s "$src" "$dest" && echo "linked $dest"
}

case "$1" in
    link)
        link "$2"
        ;;
    *)
        status=0

        for dir in "$DOTFILES_CONFIGS"/*; do
            link "$(basename "$dir")" || status=1
        done

        exit "$status"
esac
