
UUID='ee440b27-f2cf-4f36-acd6-d71faf3b7e9e'

grep -Fq "$UUID" "${HOME}/.bashrc" || echo "${_PATCHES}/hook.purge-byobu-timer.sh" >> "${HOME}/.bashrc"

unset UUID
