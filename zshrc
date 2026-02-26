# ~/.zshrc — sources all modular config files from ~/.zsh/conf.d/
for f in ~/.zsh/conf.d/*.zsh; do
  source "$f"
done
