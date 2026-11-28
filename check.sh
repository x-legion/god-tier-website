#!/usr/bin/env bash
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
python3 - "$HERE" <<'PY'
import hashlib, json, pathlib, re, sys
root = pathlib.Path(sys.argv[1])
m = json.loads((root / 'DEPLOY-MANIFEST.json').read_text(encoding='utf-8'))
assert m['schema'] == 'god-tier-website.deploy-manifest/v1', 'bad manifest schema'
assert m['version'] == '4.0', 'bad manifest version'
for rel, expected in m['files'].items():
    p = root / rel
    assert p.is_file(), f'missing: {rel}'
    got = hashlib.sha256(p.read_bytes()).hexdigest()
    assert got == expected, f'checksum mismatch: {rel}'
skill = (root / 'SKILL.md').read_text(encoding='utf-8')
assert 'version: "4.0"' in skill, 'SKILL.md is not v4.0'
assert '```toon' in skill, 'TOON block missing'
for token in ('Q10', 'UNVERIFIED', 'U12', 'M12', 'visual'):
    assert token in skill, f'missing gate/taste token: {token}'
cap = json.loads((root / 'references/capabilities.json').read_text(encoding='utf-8'))
assert cap['count'] == 117, 'capability count is not 117'
ids = [r['id'] for r in cap['rules']]
assert len(set(ids)) == 117, 'duplicate capability id'
print(f"check OK: {len(m['files'])} files, 117 rules, Q1-Q10")
PY
bash "$HERE/install.sh" --dry-run >/dev/null
echo 'installer dry-run OK'
