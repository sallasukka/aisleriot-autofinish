#!/bin/sh
# AisleRiot with Klondike auto-finish.
# Modified game: ~/.local/share/aisleriot-autofinish/klondike.scm
# Uninstall: rm ~/.local/bin/sol ~/.local/share/applications/sol.desktop
MOD="$HOME/.local/share/aisleriot-autofinish"
# Keep the source newer than the system .go so that it still wins
# after an aisleriot upgrade.
touch "$MOD/klondike.scm" 2>/dev/null
GUILE_LOAD_PATH="$MOD${GUILE_LOAD_PATH:+:$GUILE_LOAD_PATH}"
export GUILE_LOAD_PATH
exec /usr/games/sol "$@"
