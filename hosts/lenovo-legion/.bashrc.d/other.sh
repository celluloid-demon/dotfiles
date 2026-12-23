
# Fastfetch (Only run inside Byobu - avoids running fastfetch twice on systems where byobu loads automatically)
if [[ -n "$BYOBU_TTY" ]]; then

  command -v fastfetch >/dev/null 2>&1 && fastfetch

fi
