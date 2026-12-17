export PATH="$HOME/.npm-global/bin:$PATH"
export PATH="/usr/bin:$PATH"
autoload -Uz compinit && compinit

# Install antidote if not present
[[ -d ~/.antidote ]] || git clone --depth=1 https://github.com/mattmc3/antidote.git ~/.antidote
source ~/.antidote/antidote.zsh
antidote load
setopt autocd

# Drift Terminal Screensaver
#export DRIFT_TIMEOUT=500   # seconds of inactivity (default: 120)
#eval "$(drift shell-init zsh)"


# Starship prompt
eval "$(starship init zsh)"

# Tools
eval "$(fzf --zsh)"
eval "$(zoxide init zsh)"

# History
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt SHARE_HISTORY HIST_IGNORE_DUPS

# Aliases
alias yeet="sudo pacman -R"
alias Yeet="sudo pacman -Rcns"
alias gn="sudo shutdown now"
alias gpush="git push -u origin main"
alias gpull="git pull"
alias gc="git commit -m"
alias nogaps="hyprctl keyword general:gaps_in 0 && hyprctl keyword general:gaps_out 0"
alias pls="sudo "
alias install="sudo pacman -S "
alias s="yay -S"
alias S="yay"
alias ff="fastfetch"
#alias cat='bat'
alias ls='eza --icons'

# Functions
gclone() { git clone "https://github.com/$1"; }

function bak() {
    cp "$1" "$1.bak"
    echo "Backed up $1 to $1.bak"
}

repo() {
  local repo
  repo=$(gh repo list --limit 100 --json nameWithOwner -q '.[].nameWithOwner' | fzf --prompt="Clone repo: ")
  [[ -z "$repo" ]] && return
  gh repo clone "$repo" -- --recurse-submodules
}

function mkcd() {
    mkdir -p "$1" && cd "$1"
}

# Misc
export XDG_RUNTIME_DIR=/run/user/$(id -u)
export PATH="$PATH:$HOME/.local/bin"
export EDITOR=nvim
export VISUAL=nvim

fastfetch





# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
