# Config

# History
SAVEHIST=1000000000000000  # Save most-recent 10000 lines
HISTFILE=~/.zsh_history

# Source secrets
if [[ -f $HOME/.secrets ]]; then source $HOME/.secrets; fi

# Use vi mode
bindkey -v

# makes esc much snappier
KEYTIMEOUT=10

# allow us to open the command line in nvim for focused editing
autoload -z edit-command-line
zle -N edit-command-line
bindkey -M vicmd v edit-command-line

# make option left/right move by words
bindkey -M viins '^[[1;3D' backward-word
bindkey -M viins '^[[1;3C' forward-word

# make cmd left/right jump to start/end of line
bindkey -M viins '^[[1;9D' beginning-of-line
bindkey -M viins '^[[1;9C' end-of-line

# make cmd backspace delete the word
bindkey -M viins '^[^?' backward-kill-word

# if atuin isn't installed, make ctrl + r do backwards search
bindkey "^R" history-incremental-search-backward


# PATH configuration

# cargo
export PATH="$HOME/.cargo/bin:$PATH"

# sudo cargo
export PATH="/root/.cargo/bin:$PATH"

# general scripts
export PATH="$HOME/code/scripts/general:$PATH"

# npm-global
export PATH="$HOME/.npm-global/bin:$PATH"

# smolcc
export PATH="$HOME/code/smolcc:$PATH"

# pycharm
export PATH="/Applications/PyCharm.app/Contents/MacOS:$PATH"

# trash-cli
export PATH="/opt/homebrew/opt/trash-cli/bin:$PATH"

# gcloud extensions
export PATH="$PATH:/opt/homebrew/share/google-cloud-sdk/bin"

# set nvim as the default editor
export EDITOR=nvim

# uv source script
if [[ -f ~/.local/bin/env ]]; then . "$HOME/.local/bin/env"; fi

# Aliases

# use aliases in sudo
alias sudo='sudo '

# set dlph to autorun dolphin without outputting text to the terminal
alias dlph="nohup dolphin . >/dev/null 2>&1 &"

if which eza > /dev/null; then
  # set l to eza
  alias l="eza -a"

  # set ll to eza -l
  alias ll="eza -la"
else
  alias l="ls -a"
  alias ll="ls -la"
fi

if ! which zoxide > /dev/null; then
  alias z="cd"
fi

# set c to clear
alias c="clear"

if which trash-put > /dev/null; then
  # remind me to use trash-cli instead of rm
  alias rm="echo 'rm is cringe tbh, use tp instead'"
  
  # shorten trash-cli commands
  alias tp="trash-put"
  alias tls="trash-list"
  alias tre="trash-restore"
fi

# systemd aliases

# set sl to systemctl 
alias sl="systemctl"

# set jl to journalctl 
alias jl="journalctl"

alias srch='sudo dnf search'

alias inst='sudo dnf install'

alias flushdns='sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder'

[ "$TERM" = "xterm-kitty" ] && alias ssh="kitty +kitten ssh"


# Init scripts for tools

if which zoxide > /dev/null; then eval "$(zoxide init zsh)"; fi

if which starship > /dev/null; then eval "$(starship init zsh)"; fi

if which atuin > /dev/null; then eval "$(atuin init zsh --disable-up-arrow)"; fi


# Utilities

# Ctrl + L pastes the output of the last command

insert_last_output() {
  LBUFFER+="$(eval $(fc -ln -1))"
}
zle -N insert_last_output
bindkey '^L' insert_last_output  # Ctrl+L

# zsh function to copy to clipboard
copy() {
  local b64
  b64=$(cat "${@:--}" | base64 | tr -d '\n')
  printf '\e]52;c;%s\a' "$b64" > /dev/tty
}

# for scc to be able to cd
scc() { if [ "$1" = cd ]; then cd "$(command scc cd "$2")"; else command scc "$@"; fi; }

