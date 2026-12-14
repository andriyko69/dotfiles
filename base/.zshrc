. "$HOME/.local/bin/env"
# PATH
export PATH="$HOME/.local/bin:$PATH"
export EDITOR="nvim"

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS SHARE_HISTORY INC_APPEND_HISTORY

# Completion (case-insensitive + arrow menu)
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' menu select

# Keybinds (Home/End/Delete/Ctrl+Arrows)
bindkey -e
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[3~' delete-char
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

# Minimal forest/mint prompt
PROMPT='%F{10}%n@%m%f %F{14}%~%f %F{10}$%f '

# Fish-like autosuggestions & syntax highlighting
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

eval $(keychain --eval --quiet id_ed25519)

alias xi="sudo xbps-install"

# fnm (Node.js version manager)
FNM_PATH="$HOME/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
  export PATH="$FNM_PATH:$PATH"
  eval "$(fnm env --use-on-cd --shell zsh)"
fi

export PNPM_HOME="$HOME/.local/share/pnpm/bin"
[ -d "$PNPM_HOME" ] && export PATH="$PNPM_HOME:$PATH"
