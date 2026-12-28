#!/bin/bash

set -x

install_standard() {
    setup/dotconfig.sh link nvim || exit 1
    rustup toolchain install nightly
}

install_macos() {
    brew install --head neovim

    install_standard
}

install_ubuntu() {
    install_standard
}

install_infrastructure() {
    setup/dotconfig.sh link nvim || exit 1

    if command -v rustup >/dev/null && ! rustup toolchain list | grep -q '^nightly'; then
        rustup toolchain install nightly
    fi
}

update() {
    brew reinstall neovim --fetch-head
}

case "$1" in
    install_macos)
        install_macos
        ;;

    install_ubuntu)
        install_ubuntu
        ;;

    install_infrastructure)
        install_infrastructure
        ;;

    update)
        update
        ;;

    *)
        echo "install_macos | install_ubuntu | install_infrastructure | update"
esac
