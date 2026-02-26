# ~/.zsh/conf.d/prompt.zsh — Shell prompt, navigation tools, and welcome screen

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
eval $(thefuck --alias)

source ~/.zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source ~/.zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

neofetch
