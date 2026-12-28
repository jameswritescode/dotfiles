#!/bin/bash

# shellcheck source=/dev/null
source "${BASH_SOURCE%/*}/helpers/zsh_custom.sh"

curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

rustup toolchain add stable
rustup toolchain add nightly

# shellcheck disable=SC2016
add_to_zsh_custom 'export PATH="$HOME/.cargo/bin:$PATH"'
