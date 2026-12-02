#!/bin/bash
# Crea Dictator-0.1.0.dmg con Dictator.app dentro. Sul Mac: bash Build/crea-app.sh && bash Build/crea-dmg.sh
set -e
cd "$(dirname "$0")/.."
[ -d Dictator.app ] || { echo "Manca Dictator.app: lancia prima Build/crea-app.sh"; exit 1; }
rm -f Dictator-0.1.0.dmg
hdiutil create -volname Dictator -srcfolder Dictator.app -ov -format UDZO Dictator-0.1.0.dmg
echo "OK: $(pwd)/Dictator-0.1.0.dmg"
