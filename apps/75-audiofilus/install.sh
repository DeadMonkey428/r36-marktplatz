#!/bin/sh
# Audiofilus als PortMaster-Port ueber harbourmaster (wie im PortMaster selbst; Einstellungen bleiben bei Updates)
set -e
echo "Lade Audiofilus"
sudo /opt/system/Tools/PortMaster/harbourmaster install \
    "https://github.com/PortsMaster/PortMaster-New/releases/download/$LAUNCHER_APP_VERSION/audiofilus.zip" 2>/dev/null   # stderr: Debug-Log
[ -f "/roms/ports/Audiofilus.sh" ] || { echo "Audiofilus.sh fehlt nach der Installation"; exit 1; }
sync
echo "Audiofilus installiert"
