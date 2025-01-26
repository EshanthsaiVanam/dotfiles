# Shell aliases I keep around. Mostly bash/zsh-compatible.

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Listing
alias ll='ls -lah'
alias la='ls -A'

# Git shorthands
alias gst='git status -sb'
alias gco='git checkout'
alias gcm='git commit -m'
alias gp='git push'
alias gpl='git pull'
alias gl='git log --oneline --graph --decorate -20'
alias gd='git diff'
alias gds='git diff --staged'

# Python
alias py='python3'
alias venv='python3 -m venv .venv && source .venv/bin/activate'
alias act='source .venv/bin/activate'

# Networking
alias myip='curl -s ifconfig.me'
alias ports='lsof -i -P -n | grep LISTEN'

# Quick edits
alias vimrc='${EDITOR:-vim} ~/.vimrc'
alias bashrc='${EDITOR:-vim} ~/.bashrc'
alias zshrc='${EDITOR:-vim} ~/.zshrc'

# Misc
alias path='echo $PATH | tr ":" "\n"'
alias reload='exec "$SHELL" -l'
alias t='date "+%H:%M:%S"'
