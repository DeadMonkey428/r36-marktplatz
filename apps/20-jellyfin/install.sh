#!/bin/sh
# Switchfin (Jellyfin-Client) als PortMaster-Port nach /roms/ports; Einstellungen (switchfin/conf) bleiben.
set -e
url="https://github.com/PortsMaster/PortMaster-New/releases/download/$LAUNCHER_APP_VERSION/switchfin.zip"
pm=/opt/system/Tools/PortMaster
tmp=/tmp/switchfin.install
rm -rf "$tmp" && mkdir -p "$tmp"
echo "Lade Switchfin"
curl -fL# --max-time 300 -o "$tmp/switchfin.zip" "$url"
echo "Entpacke"
unzip -q "$tmp/switchfin.zip" -d "$tmp/x"
# Sicherung neben dem Ziel: uebersteht einen Abbruch mitten im Kopieren, der naechste Lauf nimmt sie wieder
bak=/roms/ports/.switchfin-conf
[ -d /roms/ports/switchfin/conf ] && rm -rf "$bak" && cp -r /roms/ports/switchfin/conf "$bak"
echo "Kopiere nach /roms/ports"
rm -rf /roms/ports/switchfin
cp -r "$tmp/x/switchfin" "$tmp/x/Switchfin.sh" /roms/ports/
[ -d "$bak" ] && rm -rf /roms/ports/switchfin/conf && cp -r "$bak" /roms/ports/switchfin/conf && rm -rf "$bak"
rm -rf "$tmp"
# Weston-Runtime (55 MB) jetzt holen, sonst laedt das Startskript sie beim ersten Start ohne Anzeige
if [ ! -f "$pm/libs/weston_pkg_0.2.squashfs" ]; then
    echo "Lade Weston-Runtime (55 MB)"
    sudo "$pm/harbourmaster" --quiet runtime_check weston_pkg_0.2.squashfs 2>/dev/null   # stderr: Debug-Log
fi
[ -f "$pm/libs/weston_pkg_0.2.squashfs" ] || { echo "Weston-Runtime fehlt"; exit 1; }
sync
echo "Switchfin installiert"
