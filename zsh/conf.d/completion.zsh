# ~/.zsh/conf.d/completion.zsh — Completion settings

autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
