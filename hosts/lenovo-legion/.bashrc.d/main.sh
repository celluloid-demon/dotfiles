
###############################
#                             #
#          Bootstrap          #
#                             #
###############################

# Declare (temporary) constants, will unset later (incompatible with 'readonly')
_DOTFILES="${HOME}/.dotfiles"
_LIB="${_DOTFILES}/lib/bash"

_ALIASES="${_LIB}/aliases"
_COMPLETIONS="${_LIB}/completions"
_FUNCTIONS="${_LIB}/functions"
_HELPER_SCRIPTS="${_LIB}/helper-scripts"
_OTHER="${_LIB}/other"
_PATCHES="${_LIB}/patches"

_PLAYBOOKS="${_DOTFILES}/lib/ansible/playbooks"

#############################
#                           #
#          Aliases          #
#                           #
#############################

[ -f "${_ALIASES}/checksum.sh"   ] && . "${_ALIASES}/checksum.sh"
[ -f "${_ALIASES}/common.sh"     ] && . "${_ALIASES}/common.sh"
[ -f "${_ALIASES}/docker.sh"     ] && . "${_ALIASES}/docker.sh"
[ -f "${_ALIASES}/ds_store.sh"   ] && . "${_ALIASES}/ds_store.sh"
[ -f "${_ALIASES}/git.sh"        ] && . "${_ALIASES}/git.sh"
[ -f "${_ALIASES}/nano.sh"       ] && . "${_ALIASES}/nano.sh"
[ -f "${_ALIASES}/networking.sh" ] && . "${_ALIASES}/networking.sh"
[ -f "${_ALIASES}/shell.sh"      ] && . "${_ALIASES}/shell.sh"
[ -f "${_ALIASES}/sudo.sh"       ] && . "${_ALIASES}/sudo.sh"
[ -f "${_ALIASES}/toys.sh"       ] && . "${_ALIASES}/toys.sh"

# Choose one:
  [ -f "${_ALIASES}/tre.sh"      ] && . "${_ALIASES}/tre.sh"
# [ -f "${_ALIASES}/tree.sh"     ] && . "${_ALIASES}/tree.sh"

#################################
#                               #
#          Completions          #
#                               #
#################################

[ -f "${_COMPLETIONS}/ssh.sh" ] && . "${_COMPLETIONS}/ssh.sh"

###############################
#                             #
#          Functions          #
#                             #
###############################

[ -f "${_FUNCTIONS}/compress.sh" ] && . "${_FUNCTIONS}/compress.sh"
[ -f "${_FUNCTIONS}/fs.sh"       ] && . "${_FUNCTIONS}/fs.sh"
[ -f "${_FUNCTIONS}/git.sh"      ] && . "${_FUNCTIONS}/git.sh"

####################################
#                                  #
#          Helper-scripts          #
#                                  #
####################################

if ! [[ "$PATH" =~ "${_HELPER_SCRIPTS}:" ]]; then

  PATH="${_HELPER_SCRIPTS}:${PATH}"

fi

export PATH

#############################
#                           #
#          Patches          #
#                           #
#############################

[ -f "${_PATCHES}/check.purge-byobu-timer.sh" ] && . "${_PATCHES}/check.purge-byobu-timer.sh"

DOTFILE_PATCHES="${_PATCHES}"

export DOTFILE_PATCHES

#########################################
#                                       #
#          Playbooks (Ansible)          #
#                                       #
#########################################

DOTFILE_PLAYBOOKS="${_PLAYBOOKS}"

export DOTFILE_PLAYBOOKS

###########################
#                         #
#          Other          #
#                         #
###########################

#############################
#                           #
#          Cleanup          #
#                           #
#############################

unset _ALIASES
unset _COMPLETIONS
unset _FUNCTIONS
unset _HELPER_SCRIPTS
unset _OTHER
unset _PATCHES
unset _PLAYBOOKS

# (in reverse-order, not sure it matters but here it is...)
unset _LIB
unset _DOTFILES
