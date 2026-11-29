#!/usr/bin/env bash
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DIST="$HERE/dist"
NAME="god-tier-website-v4.1.1"
TARGET="$DIST/$NAME"

bash "$HERE/check.sh"

rm -rf "$TARGET" "$DIST/$NAME.tar.gz" "$DIST/$NAME.zip"
mkdir -p "$TARGET"

python3 - "$HERE" "$TARGET" <<'PY'
import json, pathlib, shutil, sys
root, target = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
m = json.loads((root / 'DEPLOY-MANIFEST.json').read_text(encoding='utf-8'))
for rel in m['files']:
    src = root / rel
    dst = target / rel
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(src, dst)
shutil.copy2(root / 'DEPLOY-MANIFEST.json', target / 'DEPLOY-MANIFEST.json')
PY

(cd "$DIST" && tar -czf "$NAME.tar.gz" "$NAME")
if command -v zip >/dev/null 2>&1; then
  (cd "$DIST" && zip -qr "$NAME.zip" "$NAME")
fi
(cd "$DIST" && sha256sum "$NAME.tar.gz" > checksums.sha256)
if [ -f "$DIST/$NAME.zip" ]; then
  (cd "$DIST" && sha256sum "$NAME.zip" >> checksums.sha256)
fi
echo "package: $DIST/$NAME.tar.gz"
cat "$DIST/checksums.sha256"
