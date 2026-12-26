#!/bin/sh
set -eu

REPO_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"

mkdir -p "$HOME/.local/bin" "$HOME/.config"

cp -f "$REPO_DIR"/bin/* "$HOME/.local/bin/"
chmod +x "$HOME/.local/bin"/*

for d in "$REPO_DIR"/config/*; do
    [ -d "$d" ] || continue
    name="$(basename "$d")"
    mkdir -p "$HOME/.config/$name"
    cp -rf "$d"/. "$HOME/.config/$name/"
done

printf 'Installed lilith dotfiles to %s/.local/bin and %s/.config\n' "$HOME" "$HOME"
