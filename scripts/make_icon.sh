#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
OUT="PBRanked/Resources/Assets.xcassets/AppIcon.appiconset/icon-1024.png"
if [ -f "$OUT" ]; then echo "icon already present: $OUT"; exit 0; fi
base64 -D -i PBRanked/Resources/icon-1024.png.b64 -o "$OUT" 2>/dev/null || base64 --decode PBRanked/Resources/icon-1024.png.b64 > "$OUT"
ls -l "$OUT"
