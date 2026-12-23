if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

plugins=(
  git
  zsh-autosuggestions
  fzf-tab
  zsh-syntax-highlighting
  copyfile
  fluxcd
  1password
  z
  tmux
)

source $ZSH/oh-my-zsh.sh

source ~/powerlevel10k/powerlevel10k.zsh-theme

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Aliases
alias cls='clear'
alias vi='nvim'
alias vim='nvim'
alias ks='kubeswap'
alias f9='flux9s'
alias k9s='sofka'
alias k9='sofka'
alias ff='fastfetch'
alias ls='eza'
alias l='eza -lah'
alias cat='bat -p'
alias kx='k9s'
alias k='kubectl'

complete -o default -F __start_kubectl k

export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"

# opencode
export PATH="$HOME/.opencode/bin:$PATH"
export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"

export EDITOR=nvim
export VISUAL=nvim

if [[ -n "$WSL_DISTRO_NAME" || -r /proc/sys/fs/binfmt_misc/WSLInterop ]]; then
  [[ -f ~/.wslrc ]] && source ~/.wslrc
fi
