#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$HOME/.config" "$HOME/.config/tmux" "$HOME/.local/bin"

links=(
  "$DOTFILES_DIR/hypr:$HOME/.config/hypr"
  "$DOTFILES_DIR/nvim:$HOME/.config/nvim"
  "$DOTFILES_DIR/starship/starship.toml:$HOME/.config/starship.toml"
  "$DOTFILES_DIR/tmux/.tmux.conf:$HOME/.tmux.conf"
  "$DOTFILES_DIR/tmux/which-key.json:$HOME/.config/tmux/which-key.json"
  "$DOTFILES_DIR/tmux/bin/tmux-launcher:$HOME/.local/bin/tmux-launcher"
  "$DOTFILES_DIR/tmux/bin/tmux-sessionizer:$HOME/.local/bin/tmux-sessionizer"
  "$DOTFILES_DIR/zsh/.zshrc:$HOME/.zshrc"
)

for entry in "${links[@]}"; do
  src="${entry%%:*}"
  dst="${entry#*:}"
  if [[ ! -e "$src" ]]; then
    echo "Missing source: $src" >&2
    exit 1
  fi
  ln -sfn "$src" "$dst"
  echo "Linked $dst -> $src"
done
