# Powerlevel10k instant prompt
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

dotfiles_zsh_dir=${ZDOTDIR:-$HOME}
if [[ "$OSTYPE" == darwin* && -z "${HOMEBREW_PREFIX:-}" ]]; then
  for dotfiles_brew in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [[ -x "$dotfiles_brew" ]]; then
      eval "$("$dotfiles_brew" shellenv)"
      break
    fi
  done
  unset dotfiles_brew
fi
export ZSH="$HOME/.oh-my-zsh"
if [[ -r "$HOME/antigen.zsh" ]]; then
  source "$dotfiles_zsh_dir/.antigenrc"
fi

source "$dotfiles_zsh_dir/.zsh_aliases"
source "$dotfiles_zsh_dir/.zsh_funcs"
[[ ! -r "$dotfiles_zsh_dir/.p10k.zsh" ]] || source "$dotfiles_zsh_dir/.p10k.zsh"

export EDITOR=nvim
export NVM_DIR="$HOME/.nvm"
if [[ -s "$NVM_DIR/nvm.sh" ]]; then
  source "$NVM_DIR/nvm.sh"
  [[ ! -s "$NVM_DIR/bash_completion" ]] || source "$NVM_DIR/bash_completion"
elif [[ -s /usr/share/nvm/init-nvm.sh ]]; then
  source /usr/share/nvm/init-nvm.sh
elif [[ -n "${HOMEBREW_PREFIX:-}" && -s "$HOMEBREW_PREFIX/opt/nvm/nvm.sh" ]]; then
  source "$HOMEBREW_PREFIX/opt/nvm/nvm.sh"
fi

export GOHOME="$HOME/go"
typeset -U path
path=("$HOME/.local/bin" "$GOHOME/bin" "${path[@]}" /usr/local/go/bin)
(( $+commands[thefuck] )) && eval "$(thefuck --alias)"

[[ ! -r "$dotfiles_zsh_dir/.zsh_local" ]] || source "$dotfiles_zsh_dir/.zsh_local"
unset dotfiles_zsh_dir
