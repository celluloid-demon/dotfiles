
HOOK="${_PATCHES}/hook.purge-byobu-timer.sh"
UUID='ee440b27-f2cf-4f36-acd6-d71faf3b7e9e'

if ! grep -Fq "$UUID" "${HOME}/.bashrc"; then

  # Give .bashrc a one-liner to run that we can add / remove via it's (commented) UUID:
  cat "${HOOK}" >> "${HOME}/.bashrc"

fi

unset HOOK
unset UUID
