#!/bin/bash
# Installiert das Dashboard in FHEMWEB (Standard: /opt/fhem/www/homedash)
# Aufruf auf dem Raspberry Pi:  sudo bash install.sh
set -e
FHEM_WWW="${FHEM_WWW:-/opt/fhem/www}"
SRC="$(cd "$(dirname "$0")" && pwd)/index.html"

if [ ! -d "$FHEM_WWW" ]; then
  echo "FHEM-www-Verzeichnis $FHEM_WWW nicht gefunden."
  echo "Pfad angeben mit:  sudo FHEM_WWW=/pfad/zu/fhem/www bash install.sh"
  exit 1
fi
[ -f "$SRC" ] || { echo "index.html nicht neben install.sh gefunden."; exit 1; }

mkdir -p "$FHEM_WWW/homedash"
cp "$SRC" "$FHEM_WWW/homedash/index.html"
OWNER="$(stat -c '%U:%G' "$FHEM_WWW")"
chown -R "$OWNER" "$FHEM_WWW/homedash"

IP="$(hostname -I 2>/dev/null | awk '{print $1}')"
echo "Fertig. Dashboard öffnen unter:"
echo "  http://${IP:-<pi-ip>}:8083/fhem/homedash/index.html"
