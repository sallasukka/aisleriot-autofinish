#!/bin/sh
# Poistaa automaattisen lopetuksen; alkuperäinen AisleRiot jää käyttöön.
rm -f "$HOME/.local/bin/sol" "$HOME/.local/share/applications/sol.desktop"
rm -rf "$HOME/.local/share/aisleriot-autofinish"
update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
echo "Poistettu. Käynnistä Solitaire uudelleen."
