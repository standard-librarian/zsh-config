# ~/.zsh/conf.d/tools.zsh — Tool initializations: fzf, nvm, pnpm, asyncapi, sgpt

# fzf
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# pnpm
export PNPM_HOME="/Users/admin/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# AsyncAPI CLI autocomplete
ASYNCAPI_AC_ZSH_SETUP_PATH=/Users/admin/Library/Caches/@asyncapi/cli/autocomplete/zsh_setup
test -f $ASYNCAPI_AC_ZSH_SETUP_PATH && source $ASYNCAPI_AC_ZSH_SETUP_PATH
