
# Only run inside Byobu
if [[ -n "$BYOBU_TTY" ]]; then

  # Fastfetch (like Neofetch)
  command -v fastfetch >/dev/null 2>&1 && fastfetch

fi
