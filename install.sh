#!/usr/bin/env bash

set -euo pipefail

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "This installer currently supports macOS only." >&2
  exit 1
fi

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES=(nvim zshrc tmux herdr tools ghostty starship)

if ! command -v brew >/dev/null 2>&1; then
  echo "Installing Homebrew..."
  NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew installation failed or brew is not on PATH." >&2
  exit 1
fi

echo "Installing required packages..."
brew install stow starship

echo "Stowing dotfiles into $HOME..."
cd "$REPO_ROOT"
# Real directory, so stow links only config.toml and herdr keeps its runtime files out of the repo
mkdir -p "$HOME/.config/herdr"
stow -t "$HOME" "${DOTFILES[@]}"

echo "Done."
