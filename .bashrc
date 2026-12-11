# .bashrc

# fastfetch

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

source ~/.bash_aliases
source $HOME/dev/cpp/Vulkan/1.4.363.1/setup-env.sh

eval "$(starship init bash)"
eval "$(zoxide init bash)"

# Moved this option to .inputrc to live with the other command line vi settings
#set -o vi

export EDITOR=nvim
export VISUAL=nvim

#if [[ $WEZTERM_PANE > 0 ]]; then
#    echo "$WEZTERM_PANE"
#fi

if [[ $- == *i* ]]; then
    source "$HOME/myscripts/tyrone-biggums"
fi

on_last_terminal() 
{
    local count
    count=$(pgrep -xcu "$USER" bash)
    if [[ "$count" -le 2 ]]; then
        sandman
    fi
}

trap on_last_terminal EXIT
