#!/bin/sh
# AisleRiot + Klondiken automaattinen lopetus.
# Muokattu peli: ~/.local/share/aisleriot-autofinish/klondike.scm
# Poisto: rm ~/.local/bin/sol ~/.local/share/applications/sol.desktop
MOD="$HOME/.local/share/aisleriot-autofinish"
# Pidetään lähde uudempana kuin järjestelmän .go, jotta se voittaa myös
# aisleriot-päivityksen jälkeen.
touch "$MOD/klondike.scm" 2>/dev/null
GUILE_LOAD_PATH="$MOD${GUILE_LOAD_PATH:+:$GUILE_LOAD_PATH}"
export GUILE_LOAD_PATH
exec /usr/games/sol "$@"
