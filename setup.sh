#!/usr/bin/env bash
set -euo pipefail

CONFIGS=("nvim" "tmux")

DIR_CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"
DIR_SCRIPT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)

resolve_paths() {
    local cfg="$1"
    SRC_ABS="$DIR_SCRIPT/$cfg"
    SRC_REL=$(realpath --relative-to="$DIR_CONFIG" -- "$SRC_ABS")
    DST="$DIR_CONFIG/$cfg"
}

TO_LINK=()

for cfg in "${CONFIGS[@]}"; do
    resolve_paths "$cfg"

    if [[ ! -d $SRC_ABS ]]; then
        echo "Error: source '$SRC_ABS' is not a directory" >&2
        exit 1
    fi

    if [[ -L $DST && $(readlink -- "$DST") == "$SRC_REL" ]]; then
        echo "Already linked: $DST -> $SRC_REL"
        continue
    fi

    if [[ -e $DST || -L $DST ]]; then
        echo "Error: destination path '$DST' exists" >&2
        exit 1
    fi

    TO_LINK+=("$cfg")
done

mkdir -p -- "$DIR_CONFIG"

for cfg in "${TO_LINK[@]}"; do
    resolve_paths "$cfg"

    echo ln -s -- "$SRC_REL" "$DST"
    ln -s -- "$SRC_REL" "$DST"
done
