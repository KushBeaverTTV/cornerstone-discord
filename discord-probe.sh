#!/usr/bin/env bash
# Prints the Discord state as JSON for the bar widget.
# If the helper is not installed, prints {"missing":true} so the panel can say so
# instead of looking like a working widget with Discord closed.
if command -v discord-ctl >/dev/null 2>&1; then
  exec discord-ctl state
fi
echo '{"missing":true}'
