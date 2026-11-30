# aisleriot-autofinish

Auto-finish for AisleRiot Solitaire's Klondike: once the stock and waste are empty and every tableau card is face up, the remaining cards shuffle to the foundations automatically, one at a time.

## Installation

```sh
git clone https://github.com/<user>/aisleriot-autofinish.git
cd aisleriot-autofinish
./install.sh
```

Restart Solitaire from the application menu or with `sol klondike`. Everything is installed into your home directory, so no sudo is needed and no system files are touched.

Uninstall: `./uninstall.sh`

## How it works

AisleRiot games are written in Guile Scheme, and distribution packages usually ship only the compiled `.go` files. `sol` appends its own search paths after Guile's, so a directory added to `GUILE_LOAD_PATH` takes precedence. When the modified `klondike.scm` is newer than the system `klondike.go`, Guile loads it from source.

- `klondike.scm`: Klondike from AisleRiot 3.22.31 with auto-finish added. The change is shown in `klondike-autofinish.patch`.
- `sol`: a launcher that sets `GUILE_LOAD_PATH` and keeps the modified file newer than the system version, also after package upgrades.
- `install.sh` / `uninstall.sh`: install into and remove from `~/.local`.

The moves use the game's own `delayed-call` mechanism (the same one used when you double-click a foundation), so they are animated and add to the score as usual.

## Compatibility

Tested on Ubuntu with aisleriot 1:3.22.31 (Guile 3.0). The modified file replaces the whole Klondike game, so for other AisleRiot versions, apply `klondike-autofinish.patch` to that version's source instead.

## License

GPL-3.0-or-later, like the original AisleRiot (© 1998, 2003 Jonathan Blandford and the AisleRiot authors).
