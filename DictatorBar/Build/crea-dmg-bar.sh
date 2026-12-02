#!/bin/bash
# Crea DictatorBar-0.1.0.dmg. Sul Mac: bash DictatorBar/Build/crea-app-bar.sh && bash DictatorBar/Build/crea-dmg-bar.sh
set -e
cd "$(dirname "$0")/.."
[ -d DictatorBar.app ] || { echo "Manca DictatorBar.app: lancia prima Build/crea-app-bar.sh"; exit 1; }
rm -f DictatorBar-0.1.0.dmg
hdiutil create -volname DictatorBar -srcfolder DictatorBar.app -ov -format UDZO DictatorBar-0.1.0.dmg
echo "OK: $(pwd)/DictatorBar-0.1.0.dmg"
