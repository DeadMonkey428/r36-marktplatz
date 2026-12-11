#!/bin/sh
# Grout (github.com/rommapp/grout) in genau der Version aus app.ini nach /roms/ports; Anmeldung (config.json) bleibt.
set -e
url="https://github.com/rommapp/grout/releases/download/v$LAUNCHER_APP_VERSION/Grout-ArkOS.zip"
tmp=/tmp/grout.install
rm -rf "$tmp" && mkdir -p "$tmp"
echo "Lade Grout $LAUNCHER_APP_VERSION"
curl -fL# --max-time 300 -o "$tmp/grout.zip" "$url"
echo "Entpacke"
unzip -q "$tmp/grout.zip" -d "$tmp/x"
# Sicherung neben dem Ziel: uebersteht einen Abbruch mitten im Kopieren, der naechste Lauf nimmt sie wieder
bak=/roms/ports/.grout-config.json
[ -f /roms/ports/Grout/config.json ] && cp /roms/ports/Grout/config.json "$bak"
echo "Kopiere nach /roms/ports"
rm -rf /roms/ports/Grout
cp -r "$tmp/x/Grout" "$tmp/x/Grout.sh" /roms/ports/
[ -f "$bak" ] && cp "$bak" /roms/ports/Grout/config.json && rm -f "$bak"
rm -rf "$tmp"
sync
echo "Grout $LAUNCHER_APP_VERSION installiert"
