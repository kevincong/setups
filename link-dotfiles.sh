#!/usr/bin/env bash
# Symlink dotfiles into ~. Existing files are backed up as <name>.bak.
set -euo pipefail
cd "$(dirname "$0")/dotfiles"
for f in zshrc zprofile zshenv npmrc; do
  target="$HOME/.$f"
  [ -e "$target" ] && [ ! -L "$target" ] && mv "$target" "$target.bak"
  ln -sfn "$PWD/$f" "$target"
done
