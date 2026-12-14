#!/usr/bin/env zsh

# .zprofile is the user-specific initialization file for zsh, and is read
# by both login and interactive shells, unlike .zshrc.

# Brew (Apple Silicon installs to /opt/homebrew, Intel to /usr/local)
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

source ~/Stuff/dotfiles/shell/common.sh
source ~/Stuff/dotfiles/shell/zsh/functions.zsh
source ~/Stuff/dotfiles/shell/zsh/prompt.zsh

autoload -Uz compinit promptinit
compinit -i
promptinit

zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' menu select=1
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Auto-suggestions
source `brew --prefix`/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# Syntax highlight command line
source `brew --prefix`/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Incremental search with arrows
bindkey "^[[A" history-beginning-search-backward
bindkey "^[[B" history-beginning-search-forward

# ASDF config (asdf 0.16+ is a single binary; it only needs its shims on PATH)
export PATH="${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"
