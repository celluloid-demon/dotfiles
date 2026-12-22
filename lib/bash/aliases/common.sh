
# cd

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'

# grep

export GREP_OPTIONS='--color=auto'

alias grep='grep $GREP_OPTIONS'
# alias fgrep='fgrep $GREP_OPTIONS'
# alias egrep='egrep $GREP_OPTIONS'

# ls

export LS_OPTIONS='--color=auto'
eval "$(dircolors --sh)"

alias l='ls $LS_OPTIONS -CF'
alias ll='ls $LS_OPTIONS -l'
alias la='ls $LS_OPTIONS --almost-all -l'
