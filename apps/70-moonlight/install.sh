#!/bin/sh
# Moonlight als PortMaster-Port ueber harbourmaster (wie im PortMaster selbst; Einstellungen bleiben bei Updates)
set -e
echo "Lade Moonlight"
sudo /opt/system/Tools/PortMaster/harbourmaster install \
    "https://github.com/PortsMaster/PortMaster-New/releases/download/$LAUNCHER_APP_VERSION/moonlight.zip" 2>/dev/null   # stderr: Debug-Log
[ -f "/roms/ports/Moonlight.sh" ] || { echo "Moonlight.sh fehlt nach der Installation"; exit 1; }
sync
echo "Moonlight installiert"
