#!/bin/sh
# Entfernt KOReader samt Einstellungen und dem Ordner books/
sudo /opt/system/Tools/PortMaster/harbourmaster uninstall koreader.zip 2>/dev/null
sudo rm -rf /roms/ports/koreader
sync
