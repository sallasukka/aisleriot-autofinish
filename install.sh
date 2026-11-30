#!/bin/sh
# Asentaa Klondiken automaattisen lopetuksen nykyiselle käyttäjälle.
set -e
cd "$(dirname "$0")"
MOD="$HOME/.local/share/aisleriot-autofinish"
mkdir -p "$MOD" "$HOME/.local/bin" "$HOME/.local/share/applications"
install -m 644 klondike.scm "$MOD/klondike.scm"
install -m 755 sol "$HOME/.local/bin/sol"
sed "s|^Exec=sol|Exec=$HOME/.local/bin/sol|" /usr/share/applications/sol.desktop \
  > "$HOME/.local/share/applications/sol.desktop"
update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
echo "Asennettu. Sulje Solitaire kokonaan ja käynnistä se uudelleen."
