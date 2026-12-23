
# Fastfetch (Only run inside Byobu)
if [[ -n "$BYOBU_TTY" ]]; then

  command -v fastfetch >/dev/null 2>&1 && fastfetch

fi
