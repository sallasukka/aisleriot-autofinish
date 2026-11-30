# aisleriot-autofinish

Automaattinen lopetus AisleRiot Solitairen Klondikeen: kun pakka ja
poistopino ovat tyhjiä ja kaikki pöydän kortit on käännetty kuvapuoli
ylöspäin, kortit siirtyvät itsestään perustuspinoihin yksi kerrallaan.

*Auto-finish for AisleRiot Klondike: once stock and waste are empty and all
tableau cards are face up, the remaining cards move to the foundations
automatically.*

## Asennus

```sh
git clone https://github.com/<käyttäjä>/aisleriot-autofinish.git
cd aisleriot-autofinish
./install.sh
```

Sulje Solitaire kokonaan ja käynnistä se uudelleen valikosta tai komennolla
`sol klondike`. Asennus tehdään käyttäjän kotihakemistoon, joten sudoa ei
tarvita eikä järjestelmän tiedostoihin kosketa.

Poisto: `./uninstall.sh`

## Miten se toimii

AisleRiotin pelit on kirjoitettu Guile Schemellä, ja jakelupaketit sisältävät
yleensä vain käännetyt `.go`-tiedostot. `sol` lisää omat hakupolkunsa Guilen
polkujen perään, joten `GUILE_LOAD_PATH`-muuttujaan lisätty hakemisto voittaa.
Kun muokattu `klondike.scm` on uudempi kuin järjestelmän `klondike.go`, Guile
lataa sen lähdekoodina.

- `klondike.scm`: AisleRiot 3.22.31:n Klondike, johon on lisätty automaattinen
  lopetus. Muutos näkyy tiedostossa `klondike-autofinish.patch`.
- `sol`: käynnistin, joka asettaa `GUILE_LOAD_PATH`:n ja pitää muokatun
  tiedoston uudempana kuin järjestelmän version myös päivitysten jälkeen.
- `install.sh` / `uninstall.sh`: asennus ja poisto `~/.local`-hakemistoon.

Siirrot käyttävät pelin omaa `delayed-call`-mekanismia (samaa kuin
perustuspinon tuplaklikkaus), joten ne näkyvät animoituina ja kasvattavat
pisteitä normaalisti.

## Yhteensopivuus

Testattu: Ubuntu, aisleriot 1:3.22.31 (Guile 3.0). Muokattu tiedosto
korvaa koko Klondiken, joten muilla AisleRiot-versioilla kannattaa
soveltaa `klondike-autofinish.patch` kyseisen version lähteeseen.

## Lisenssi

GPL-3.0-or-later, kuten alkuperäinen AisleRiot
(© 1998, 2003 Jonathan Blandford ja AisleRiotin tekijät).
