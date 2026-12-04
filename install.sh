#!/bin/bash

SRC_DIR="$(cd "$(dirname "$0")" && pwd)/src"

link_items() {
    local src="$1"
    local dest="$2"

    for item in "$src"/.* "$src"/*; do
        local name=$(basename "$item")
        [[ "$name" == "." || "$name" == ".." || ! -e "$item" ]] && continue

        if [[ -f "$item" ]]; then
            ln -sf "$item" "$dest/$name"
        elif [[ -d "$item" ]]; then
            mkdir -p "$dest/$name"
            link_items "$item" "$dest/$name"
        fi
    done
}

if [[ $1 ]]; then
    # remote specified, install it there
    ssh $1 "mkdir -p ~/dot" &&
        scp -r ./src ./install.sh $1:~/dot &&
        ssh $1 "~/dot/install.sh"
else
    link_items "$SRC_DIR" ~
fi
