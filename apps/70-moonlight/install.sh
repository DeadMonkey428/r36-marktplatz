#!/bin/sh
# Moonlight als PortMaster-Port ueber harbourmaster, danach Moonlight.sh fuer die R36 Ultra anpassen.
# version = <Release-Tag in PortsMaster/PortMaster-New>-r<Stand des Patches>; der Suffix loest ein Update aus.
set -e
tag="${LAUNCHER_APP_VERSION%-r*}"
echo "Lade Moonlight"
sudo /opt/system/Tools/PortMaster/harbourmaster install \
    "https://github.com/PortsMaster/PortMaster-New/releases/download/$tag/moonlight.zip" 2>/dev/null   # stderr: Debug-Log
[ -f /roms/ports/Moonlight.sh ] || { echo "Moonlight.sh fehlt nach der Installation"; exit 1; }
echo "Passe Moonlight an"
f=/roms/ports/Moonlight.sh
if ! grep -q "R36-PATCH" "$f"; then
    # osk (libgo2, nur gedrehte 320x480-Panels) -> Konsolentastatur von ArkOS4Clone; Ergebnis kommt auf stderr
    sed -i 's#\$GAMEDIR/osk "Enter PC name or IP address" | tail -n 1#python3 /opt/inttools/osk.py --backtitle Moonlight --inputbox "PC name or IP address" 2>\&1 >/dev/tty1 | tail -n 1#' "$f"
    # ungedrehte Rockchip-Ausgabe und lesbare Schrift
    sed -i 's|^cp -f \$GAMEDIR/libs/\$rklib|[ "$CFW_NAME" = ArkOS4Clone ] \&\& rklib="libmoonlight-rk.so.unrot" \&\& $ESUDO setfont /usr/share/consolefonts/Lat7-Terminus20x10.psf.gz  # R36-PATCH\n&|' "$f"
fi
grep -q "inttools/osk.py" "$f" && grep -q "R36-PATCH" "$f" || { echo "Anpassung von Moonlight.sh fehlgeschlagen"; exit 1; }
sync
echo "Moonlight installiert"
