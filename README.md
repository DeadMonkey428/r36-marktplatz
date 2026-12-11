# R36 Ultra – Marktplatz

Katalog für den Launcher der R36 Ultra. Der Launcher lädt dieses Repo als Archiv (Branch `main`)
und zeigt jeden Ordner unter `apps/` als App im Marktplatz an. Installiert wird nur, was hier liegt.

## Aufbau einer App

```
apps/
  NN-name/            Ordnername = Kennung, nur A–Z a–z 0–9 . _ -
    app.ini           Kachel wie im Launcher, dazu: version = …
    card.png          Kartengrafik, Hochformat 496×584 px (doppelte Kartengröße 248×292)
    install.sh        optional: holt das Programm
    uninstall.sh      optional: entfernt das Programm
```

`app.ini` kennt dieselben Schlüssel wie jede Kachel (`name`, `short`, `desc`, `color`, `image`, `exec`, `input`, `led` …)
und zusätzlich `version` (nur A–Z a–z 0–9 . _ -). Weicht die Version von der installierten ab, zeigt der Marktplatz „Update“.

## Regeln für install.sh

- Läuft als `ark` mit `sh`. Was root braucht, ruft `sudo` selbst auf.
- Arbeitsverzeichnis ist der Kachel-Ordner, `LAUNCHER_APP_DIR` zeigt darauf, `LAUNCHER_APP_VERSION` ist `version` aus `app.ini`.
- Installiert genau `$LAUNCHER_APP_VERSION`, nicht „latest“. Eine neue Programmversion kommt, indem `version` hier erhöht wird.
- Programme gehören nach `/roms/...` (auf `/` sind nur rund 2 GB frei).
- Idempotent: Ein zweiter Lauf (Update) überschreibt die alte Fassung und behält Benutzerdaten.
- Am Ende `sync`: ein harter Neustart ohne `sync` hinterlässt leere Dateien.
- Exit 0 heißt Erfolg. Bei Fehler bleibt die alte Kachel stehen. Ausgaben landen in `/opt/launcher/log/launcher.log`.
- Fortschritt: Der Launcher zeigt während der Installation die letzte Ausgabezeile an (also `echo "Lade …"` vor jedem Schritt).
  Downloads mit `curl -fL#`: Endet eine Zeile auf eine Prozentzahl (oder auf `12.3 MB / 52.8 MB` wie bei harbourmaster),
  wird daraus ein Fortschrittsbalken.
  Bei einem Fehler erscheint die letzte Zeile als Meldung.
- Zeitlimit 10 Minuten. SELECT+START 2 s bricht ab.

## Apps

| Ordner | App | Quelle | `version` |
|---|---|---|---|
| `20-jellyfin` | Jellyfin über Switchfin | PortMaster-Port `switchfin.zip` | Release-Tag in PortsMaster/PortMaster-New, in dem die Zip liegt |
| `60-romm` | RomM über Grout | github.com/rommapp/grout, `Grout-ArkOS.zip` | Grout-Version (braucht RomM ≥ erste drei Stellen) |
| `70-moonlight` | Moonlight: Spiele vom PC streamen (Sunshine) | PortMaster-Port `moonlight.zip` | Release-Tag (wie oben) |
| `75-audiofilus` | Audiofilus: Musik, Webradio, Podcasts, Navidrome | PortMaster-Port `audiofilus.zip` | Release-Tag |
| `80-retsend` | Retsend: Dateien per LocalSend tauschen | PortMaster-Port `retsend.zip` | Release-Tag |

PortMaster-Ports haben keine eigene Versionsnummer. Eine Zip liegt nur im Release, in dem sie gebaut wurde.
Den Tag findet man in `ports.json` des neuesten Releases unter `source.url`.
Ports ohne Sonderwünsche installiert `install.sh` mit `harbourmaster install <url>` (PortMasters eigener Installer,
der Port erscheint dann auch in PortMaster als installiert) und entfernt sie mit `harbourmaster uninstall <zip>`.

Kartengrafiken: Jellyfin-Logo aus jellyfin-ux (CC BY-SA 4.0), die übrigen Symbole selbst gezeichnet (`logo.svg`).
Neue Karte: `logo.svg` in den App-Ordner, dann im Launcher-Projekt `bash tools/build.sh cards <pfad>/apps`.

## Hinweis zur Sicherheit

Die Skripte laufen auf dem Gerät mit sudo-Rechten. Nur Inhalte hineinlegen, die du selbst geprüft hast.
