#!/bin/bash

set -xeuo pipefail

ZSHRC_PATH="$HOME/dotfiles/zsh/.zshrc"
DEST_PATH="$HOME/.zshrc"
CUSTOM_FILE="$HOME/.zsh_custom"

touch "$CUSTOM_FILE"
touch "$HOME/.df-omz-migration"

install_standard() {
    # Already linked. Appending here would write to the dotfiles' own .zshrc.
    if [ "$DEST_PATH" -ef "$ZSHRC_PATH" ]; then
        return 0
    fi

    if [ -f "$DEST_PATH" ]; then
        if ! grep -qxF "source $ZSHRC_PATH" "$DEST_PATH"; then
            echo "There is already a .zshrc, sourcing from dotfiles."
            echo "source $ZSHRC_PATH" >> "$DEST_PATH"
        fi
    else
        ln -s "$ZSHRC_PATH" "$DEST_PATH"
        echo "linked $DEST_PATH"
    fi
}

case "$1" in
    install_macos)
        if [[ "$SHELL" != */zsh ]]; then
            brew install zsh
            chsh -s /bin/zsh
        fi

        install_standard
        ;;

    install_ubuntu)
        sudo apt-get install -y zsh
        sudo chsh -s zsh
        install_standard
        ;;

    install_infrastructure)
        install_standard
        ;;
esac
