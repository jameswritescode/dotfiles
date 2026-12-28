#!/bin/bash

TPM_PATH="$HOME/.config/tmux/plugins/tpm"

install_standard() {
    setup/dotconfig.sh link tmux || exit 1

    if [ ! -d "$TPM_PATH" ]; then
        git clone https://github.com/tmux-plugins/tpm "$TPM_PATH" && echo "cloned $TPM_PATH"
    fi
}

install_macos() {
    install_standard
    brew install tmux overmind jq
}

install_ubuntu() {
    install_standard
    sudo apt install tmux
}

case "$1" in
    install_ubuntu)
        install_ubuntu
        ;;

    install_macos)
        install_macos
        ;;

    install_infrastructure)
        install_standard
        ;;
esac
