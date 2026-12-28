#!/bin/bash

# Adds a line to ~/.zsh_custom, unless it's already there.
add_to_zsh_custom() {
    local file="$HOME/.zsh_custom"

    if grep -qxF -- "$1" "$file" 2>/dev/null; then
        return 0
    fi

    # Don't join onto a last line that has no newline.
    if [ -s "$file" ] && [ -n "$(tail -c 1 "$file")" ]; then
        echo >> "$file"
    fi

    echo "$1" >> "$file"
    echo "added to $file: $1"
}
