#!/bin/sh
# Retsend als PortMaster-Port ueber harbourmaster (wie im PortMaster selbst; Einstellungen bleiben bei Updates)
set -e
echo "Lade Retsend"
sudo /opt/system/Tools/PortMaster/harbourmaster install \
    "https://github.com/PortsMaster/PortMaster-New/releases/download/$LAUNCHER_APP_VERSION/retsend.zip" 2>/dev/null   # stderr: Debug-Log
[ -f "/roms/ports/Retsend.sh" ] || { echo "Retsend.sh fehlt nach der Installation"; exit 1; }
sync
echo "Retsend installiert"
