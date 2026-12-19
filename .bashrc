#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls="ls --color=auto"
alias grep="grep --color=auto"
alias update="flatpak update --assumeyes; echo "pass" | sudo -S true && pacman -Syu --noconfirm"
alias updatesd="flatpak update --assumeyes; echo "pass" | sudo -S true && pacman -Syu --noconfirm ; shutdown -h now"


#---------------------------
# PS1
#---------------------------

# COLORS
PS1_PIPES="\[\e[1;34m\]"
PS1_USER="\[\e[1;35m\]"
PS1_HOST="\[\e[1;36m\]"
PS1_WORKSPACE="\[\e[0;32m\]"

# PROMPT
PS1=""
PS1="${PS1_PIPES}╭──• "
PS1+="${PS1_USER}\u"
PS1+="${PS1_HOST}@\h"
PS1+="${PS1_WORKSPACE}\w"
PS1+="\n"
PS1+="${PS1_PIPES}╰─$ "
PS1+="\[\e[0m\]"

fastfetch
