# -------------------------
# Path
# -------------------------

if [[ -d "/opt/homebrew/bin" ]]; then
  export PATH="/opt/homebrew/bin:$PATH"
fi

if [[ -d "/usr/local/bin" ]]; then
  export PATH="/usr/local/bin:$PATH"
fi

# -------------------------
# Editor
# -------------------------

if command -v nvim >/dev/null 2>&1; then
  export EDITOR="nvim"
  export VISUAL="nvim"
else
  export EDITOR="vim"
  export VISUAL="vim"
fi

# -------------------------
# History
# -------------------------

HISTSIZE=50000
SAVEHIST=50000
HISTFILE="$HOME/.zsh_history"

setopt AUTO_CD
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY
setopt INC_APPEND_HISTORY

# -------------------------
# Prompt
# -------------------------

autoload -Uz colors && colors

git_branch() {
  local branch
  branch=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
  if [[ -n "$branch" ]]; then
    echo " %F{magenta}git:$branch%f"
  fi
}

set_prompt() {
  PROMPT='%F{cyan}%~%f$(git_branch)
%F{green}❯%f '
}

precmd_functions+=(set_prompt)

# -------------------------
# Basic aliases
# -------------------------

alias c="clear"
alias q="exit"

if command -v eza >/dev/null 2>&1; then
  alias ls="eza --icons"
  alias ll="eza -lah --git --icons"
  alias la="eza -A --icons"
  alias l="eza -lah --icons"
else
  alias ll="ls -lah"
  alias la="ls -A"
  alias l="ls -lah"
fi

alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias path='echo $PATH | tr ":" "\n"'

# -------------------------
# Dotfiles
# -------------------------

alias dot="cd ~/dotfiles"
alias zshrc="$EDITOR ~/.zshrc"
alias sz="source ~/.zshrc"
alias reload="source ~/.zshrc"

# -------------------------
# Ghostty
# -------------------------

alias gconf="$EDITOR ~/.config/ghostty/config.ghostty"
alias gthemes="ghostty +list-themes | less"
alias gfonts="ghostty +list-fonts | less"
alias gkeys="ghostty +list-keybinds --default | less"
alias gshow="ghostty +show-config --default --docs | less"

# -------------------------
# Git
# -------------------------

alias gs="git status"
alias gd="git diff"
alias gds="git diff --staged"
alias ga="git add"
alias gap="git add -p"
alias gc="git commit"
alias gcm="git commit -m"
alias gp="git push"
alias gpl="git pull"
alias gl="git log --oneline --graph --decorate -20"
alias gla="git log --oneline --graph --decorate --all"
alias gb="git branch"
alias gco="git checkout"
alias gsw="git switch"
alias gswc="git switch -c"
alias gst="git stash"
alias gsta="git stash apply"
alias gblame="git blame"

alias gunstage="git restore --staged"
alias gundo="git restore"
alias gamend="git commit --amend"

# -------------------------
# Search / files
# -------------------------

alias grep="grep --color=auto"

if command -v rg >/dev/null 2>&1; then
  alias rgf="rg --files | rg"
fi

alias ff="find . -name"
alias tree2="tree -L 2"
alias tree3="tree -L 3"

if command -v bat >/dev/null 2>&1; then
  alias catp="bat"
else
  alias catp="cat"
fi

# -------------------------
# Python
# -------------------------

alias py="python3"
alias venv="python3 -m venv .venv"
alias activate="source .venv/bin/activate"
alias pyclean='find . -type d -name "__pycache__" -prune -exec rm -rf {} +'
alias pytest="python -m pytest"
alias pipup="python -m pip install --upgrade pip"

# -------------------------
# C++
# -------------------------

alias cpp20="clang++ -std=c++20 -Wall -Wextra -Wpedantic"
alias cpp17="clang++ -std=c++17 -Wall -Wextra -Wpedantic"

# Example:
# cpp20 main.cpp -o main && ./main

# -------------------------
# Processes / ports
# -------------------------

alias ports="lsof -i -P -n | grep LISTEN"
alias psg="ps aux | grep -i"
alias disk="df -h"
alias sizes="du -sh * | sort -h"

# -------------------------
# tmux
# -------------------------

alias t="tmux"
alias tls="tmux ls"
alias tn="tmux new -s"
alias ta="tmux attach -t"
alias tk="tmux kill-session -t"

alias tw="tmux new-session -A -s work"
alias tc="tmux new-session -A -s claude"
alias tl="tmux new-session -A -s logs"
alias tscratch="tmux new-session -A -s scratch"

# -------------------------
# Zsh plugins via Homebrew
# -------------------------

if command -v brew >/dev/null 2>&1; then
  BREW_PREFIX="$(brew --prefix)"

  if [[ -f "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]]; then
    source "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
  fi

  if [[ -f "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]]; then
    source "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
  fi
fi

# -------------------------
# Local machine-specific config
# -------------------------

if [[ -f "$HOME/.zshrc.local" ]]; then
  source "$HOME/.zshrc.local"
fi
