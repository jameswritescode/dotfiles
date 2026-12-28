#!/bin/bash

# shellcheck source=/dev/null
source "${BASH_SOURCE%/*}/helpers/zsh_custom.sh"

install_shell_integration() {
    # shellcheck disable=SC2016
    add_to_zsh_custom 'eval "$(mise activate zsh)"'
}

case "$1" in
    install_infrastructure)
        if command -v mise >/dev/null; then
            install_shell_integration
        fi
        ;;

    *)
        brew install mise
        install_shell_integration
        ;;
esac
