# zsh-config

Modular zsh configuration split into single-responsibility files, with refactored kubectl helpers and tldr pages.

## Structure

```
zshrc                   → ~/.zshrc (sources all conf.d files)
zsh/conf.d/
  aliases.zsh           general, navigation, shell aliases
  aws.zsh               AWS CLI aliases
  completion.zsh        zsh completion settings
  git.zsh               git aliases
  history.zsh           history settings
  kubernetes.zsh        kubectl aliases + helper functions
  path.zsh              PATH exports
  prompt.zsh            starship, zoxide, thefuck, plugins
  tools.zsh             fzf, nvm, pnpm, asyncapi
  secrets.zsh.example   template — copy to secrets.zsh and fill in keys
tldr/pages/common/
  kpod.md  kl.md  kex.md  kdesc.md  krm.md
  kpf.md   kcmv.md  kcme.md  kcmd.md
```

## Install

```zsh
git clone git@github.com:standard-librarian/zsh-config.git ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
```

Then create your secrets file:

```zsh
cp ~/dotfiles/zsh/conf.d/secrets.zsh.example ~/.zsh/conf.d/secrets.zsh
# edit it and add your API keys
```

## kubectl helpers

| Command | Description |
|---------|-------------|
| `kpod <query> [-n]` | Find and inspect a pod |
| `kl <query> [-f] [-t N]` | Tail pod logs |
| `kex <query> [cmd]` | Exec into a pod |
| `kdesc <query>` | Describe a pod |
| `krm <query>` | Delete a pod |
| `kpf <query> <local:pod>` | Port-forward to a pod |
| `kcmv <query>` | View ConfigMap as YAML |
| `kcme <query>` | Edit a ConfigMap |
| `kcmd <query>` | Describe a ConfigMap |
| `kc-ns <namespace>` | Switch namespace |
| `ktldr` | Browse all kubectl helpers with fzf |

Run `tldr <command>` for any of the above, or `ktldr` to browse with fzf preview.
