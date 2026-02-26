#!/usr/bin/env zsh
# install.sh — symlink dotfiles into place
set -e

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

echo "→ Creating directories..."
mkdir -p ~/.zsh/conf.d
mkdir -p ~/.local/share/tldr/pages/common

echo "→ Linking ~/.zshrc..."
ln -sf "$DOTFILES/zshrc" ~/.zshrc

echo "→ Linking conf.d files..."
for f in "$DOTFILES/zsh/conf.d"/*.zsh; do
  ln -sf "$f" ~/.zsh/conf.d/"$(basename "$f")"
done

echo "→ Linking tldr pages..."
for f in "$DOTFILES/tldr/pages/common"/*.md; do
  ln -sf "$f" ~/.local/share/tldr/pages/common/"$(basename "$f")"
done

if [[ ! -f ~/.zsh/conf.d/secrets.zsh ]]; then
  echo ""
  echo "⚠️  No secrets.zsh found. Copy the example and fill in your keys:"
  echo "   cp ~/.zsh/conf.d/secrets.zsh.example ~/.zsh/conf.d/secrets.zsh"
fi

echo ""
echo "Done! Open a new terminal or run: source ~/.zshrc"
