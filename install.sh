#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

echo "Installing dotfiles..."

if ! command -v stow >/dev/null 2>&1; then
  echo "stow is not installed."
  echo "Install it with: brew install stow"
  exit 1
fi

stow -v -t "$HOME" ghostty
stow -v -t "$HOME" zsh
stow -v -t "$HOME" tmux

echo ""
echo "Done."
echo "Restart your terminal or run: source ~/.zshrc"
