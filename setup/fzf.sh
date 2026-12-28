#!/bin/bash

set -x

# shellcheck source=/dev/null
source "${BASH_SOURCE%/*}/helpers/zsh_custom.sh"

install_shell_integration() {
    add_to_zsh_custom "source <(fzf --zsh)"
}

case "$1" in
    install_macos)
        brew install fd
        brew install fzf --HEAD
        install_shell_integration
        ;;

    install_ubuntu)
        git clone --depth 1 https://github.com/junegunn/fzf.git "$HOME/.fzf"

        "$HOME/.fzf/install" --key-bindings --completion --no-update-rc

        # shellcheck disable=SC2016
        add_to_zsh_custom 'export PATH="$HOME/.fzf/bin:$PATH"'
        install_shell_integration
        ;;

    install_infrastructure)
        if command -v fzf >/dev/null; then
            install_shell_integration
        fi
        ;;

    *)
        echo "install_macos | install_ubuntu | install_infrastructure"
esac
