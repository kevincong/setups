#!/usr/bin/env bash
# One-command setup for a fresh macOS install. Safe to re-run.
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v brew >/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv 2>/dev/null || /usr/local/bin/brew shellenv)"
fi

brew bundle --file=Brewfile

# npm globals, installed to ~/.npm-global (no sudo)
npm config set prefix "$HOME/.npm-global"
xargs -n1 npm install -g < npm-globals.txt

echo "Done. Now work through the manual steps in README.md."
