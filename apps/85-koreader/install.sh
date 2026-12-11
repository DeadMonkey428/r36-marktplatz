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
echo "Passe KOReader an"
# KOReader-Unterprozesse mit _exit beenden: exit() liesse Treiber-/libcrusty-Aufraeumer laufen,
# die das mit dem Hauptprozess geteilte DRM-Display abbauen (schwarzer Bildschirm, "pageflip -2"). Idempotent.
u=/roms/ports/koreader/koreader/ffi/util.lua
if ! grep -q "R36-PATCH" "$u"; then
    sed -i 's|^function util.runInSubProcess(|pcall(ffi.cdef, "void _exit(int);")  -- R36-PATCH\n&|' "$u"
    sed -i 's|^                os.exit((pid < 0) and 1 or 0)$|                C._exit((pid < 0) and 1 or 0)  -- R36-PATCH|' "$u"
    sed -i 's|^        os.exit(0)$|        C._exit(0)  -- R36-PATCH|' "$u"
fi
[ "$(grep -c "R36-PATCH" "$u")" = 3 ] || { echo "Anpassung von ffi/util.lua fehlgeschlagen"; exit 1; }
mkdir -p "$d/books"
sync
echo "KOReader installiert"
