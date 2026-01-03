# .bashrc file for development environment setup

# Alias definitions
alias ll='ls -la'
alias gs='git status'
alias gp='git pull'
alias gc='git commit -m'

# Environment variables
export EDITOR='vim'
export PATH="$HOME/bin:$PATH"

# Custom prompt
PS1='\u@\h:\w\$ '

# Load additional scripts if they exist
if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# Enable color support for ls and grep
export CLICOLOR=1
export LSCOLORS=GxFxCxDxBxegedabagacad
export GREP_OPTIONS='--color=auto'
export GREP_COLOR='1;32'