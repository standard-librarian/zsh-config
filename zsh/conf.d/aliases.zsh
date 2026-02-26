# ~/.zsh/conf.d/aliases.zsh — General, navigation, and shell aliases

# Better ls
alias ls='eza --icons --group-directories-first'
alias ll='eza -lah --icons --group-directories-first'
alias lt='eza --tree --level=2 --icons'
alias cat='bat --style=plain --paging=never'
alias catt='bat'   # full-featured bat with paging
alias wt='fuck'

# Navigation
alias c='clear'
alias ..='cd ..'
alias ...='cd ../..'
alias projects='cd ~/Projects'
alias 4sale='cd ~/Projects/4sale/'

# Zsh config
alias nz='nvim ~/.zshrc'
alias sz='source ~/.zshrc'
alias zd='zed'

# Local AI agent (sgpt)
_ask_function() {
    sgpt "$*"
}
alias hey,='noglob _ask_function'
