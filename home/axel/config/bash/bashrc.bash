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

alias x='sync; clear -x; exec bash'
alias s=sudo
alias cf='cd ~/fedora-config'
alias cfh='cd ~/fedora-config/home/axel'
alias e=$EDITOR
alias g=git
alias lg=lazygit

alias l='ls -Ahl'
alias c=cd
alias ..='cd ..'
alias md='mkdir -p'
alias wcp=wl-copy
