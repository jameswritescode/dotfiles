#!/bin/bash

# shellcheck source=/dev/null
source "${BASH_SOURCE%/*}/helpers/zsh_custom.sh"

install_shell_integration() {
    # shellcheck disable=SC2016
    add_to_zsh_custom 'if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi'
}

install_macos() {
    brew install worktrunk
    install_shell_integration
}

case "$1" in
    install_macos)
        install_macos
        ;;

    *)
        echo "install_macos"
esac
