
# Source: https://github.com/mathiasbynens/dotfiles

# Print each PATH entry on a separate line
alias print-pretty-path='echo -e ${PATH//:/\\n}'

# Reload the shell (i.e. invoke as a login shell)
alias reload="exec ${SHELL} -l"
