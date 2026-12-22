#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

alias sp='sudo pacman -Syyu'
alias grubc='sudo nano /etc/default/grub'
alias grubu='sudo grub-mkconfig -o /boot/grub.cfg'
alias aya='ssh root@100.101.77.1'
alias shut='shutdown now'

./neo-trogfetch/neo-trogfetch


