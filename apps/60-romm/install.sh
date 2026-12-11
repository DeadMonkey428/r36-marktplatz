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
[ -f /roms/ports/Grout/config.json ] && cp /roms/ports/Grout/config.json "$tmp/config.json"
echo "Kopiere nach /roms/ports"
rm -rf /roms/ports/Grout
cp -r "$tmp/x/Grout" "$tmp/x/Grout.sh" /roms/ports/
[ -f "$tmp/config.json" ] && cp "$tmp/config.json" /roms/ports/Grout/config.json
rm -rf "$tmp"
sync
echo "Grout $LAUNCHER_APP_VERSION installiert"
