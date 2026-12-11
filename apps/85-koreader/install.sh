#!/bin/sh
# KOReader als PortMaster-Port. Die innere koreader.zip entpackt das Startskript sonst beim ersten Start ohne Anzeige
# (und haengt bei einem Update an der Rueckfrage von unzip). Bei einem Update bleiben settings/ (OPDS, Sync) und books/.
set -e
tag="${LAUNCHER_APP_VERSION%-r*}"   # version = <Release-Tag>-r<Stand der Kachel>
d=/roms/ports/koreader
echo "Lade KOReader"
sudo /opt/system/Tools/PortMaster/harbourmaster install \
    "https://github.com/PortsMaster/PortMaster-New/releases/download/$tag/koreader.zip" 2>/dev/null   # stderr: Debug-Log
[ -f /roms/ports/KOReader.sh ] && [ -f "$d/koreader.zip" ] || { echo "KOReader fehlt nach der Installation"; exit 1; }
echo "Entpacke KOReader"
if [ -d "$d/koreader/settings" ]; then
    unzip -o -q "$d/koreader.zip" -d "$d/koreader" -x 'settings/*'
else
    unzip -o -q "$d/koreader.zip" -d "$d/koreader"
fi
rm -f "$d/koreader.zip"
mkdir -p "$d/books"
sync
echo "KOReader installiert"
