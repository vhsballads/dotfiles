# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

# CARGO PATH DEFAULT

export PATH="$HOME/.cargo/bin:$PATH"

# DEFAULT CLIENT FOR PASSWORDS

export SSH_AUTH_SOCK="$HOME/.var/app/com.bitwarden.desktop/data/.bitwarden-ssh-agent.sock"

# NNN SETTINGS

alias nnn='NO_COLOR=1 nnn'

# HISTORY

HISTSIZE=100000
HISTFILESIZE=200000
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend

# SHELL TOOLS (each one only loads if it is installed)

if [[ $- == *i* ]]; then
    # ctrl+r history, ctrl+t files, alt+c folders
    command -v fzf >/dev/null && eval "$(fzf --bash)"
    # z <part of a folder name>
    command -v zoxide >/dev/null && eval "$(zoxide init bash)"
fi
