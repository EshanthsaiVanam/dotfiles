#!/usr/bin/env bash
# Symlink dotfiles into the home directory. Idempotent.
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {
  local src="$DOTFILES_DIR/$1"
  local dst="$HOME/$2"
  if [[ -L "$dst" ]]; then
    rm "$dst"
  elif [[ -e "$dst" ]]; then
    echo "  backing up $dst -> $dst.bak"
    mv "$dst" "$dst.bak"
  fi
  ln -s "$src" "$dst"
  echo "  linked $dst"
}

echo "Installing dotfiles from $DOTFILES_DIR"
link "git/.gitconfig"        ".gitconfig"
link "git/.gitignore_global" ".gitignore_global"
link "shell/aliases.sh"      ".aliases.sh"
[[ -f tmux/tmux.conf ]] && link "tmux/tmux.conf" ".tmux.conf"

echo ""
echo "Done. Add 'source ~/.aliases.sh' to your shell rc if not already there."
