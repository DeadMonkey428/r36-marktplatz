#!/bin/sh
# Audiofilus als PortMaster-Port ueber harbourmaster (wie im PortMaster selbst; Einstellungen bleiben bei Updates)
set -e
tag="${LAUNCHER_APP_VERSION%-r*}"   # version = <Release-Tag>-r<Stand der Kachel>
echo "Lade Audiofilus"
sudo /opt/system/Tools/PortMaster/harbourmaster install \
    "https://github.com/PortsMaster/PortMaster-New/releases/download/$tag/audiofilus.zip" 2>/dev/null   # stderr: Debug-Log
[ -f "/roms/ports/Audiofilus.sh" ] || { echo "Audiofilus.sh fehlt nach der Installation"; exit 1; }
sync
echo "Audiofilus installiert"
