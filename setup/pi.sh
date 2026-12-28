#!/bin/bash

set -xeuo pipefail

# shellcheck source=/dev/null
source "${BASH_SOURCE%/*}/helpers/zsh_custom.sh"

install_standard() {
    mkdir -p "$HOME/.config/pi"
    mkdir -p "$HOME/.pi"
    ln -sfn "$HOME/.config/pi" "$HOME/.pi/agent"

    bunx @every-env/compound-plugin install compound-engineering --to pi

    pnpm install -g @mariozechner/pi-coding-agent

    # shellcheck disable=SC2016
    add_to_zsh_custom 'export PI_CODING_AGENT_DIR="$HOME/.config/pi"'
}

install_standard
