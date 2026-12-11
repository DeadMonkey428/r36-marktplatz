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
  Downloads mit `curl -fL#`: Endet eine Zeile auf eine Prozentzahl, wird daraus ein Fortschrittsbalken.
  Bei einem Fehler erscheint die letzte Zeile als Meldung.
- Zeitlimit 10 Minuten. SELECT+START 2 s bricht ab.

## Hinweis zur Sicherheit

Die Skripte laufen auf dem Gerät mit sudo-Rechten. Nur Inhalte hineinlegen, die du selbst geprüft hast.
