#!/usr/bin/env bash
set -euo pipefail
flutter pub deps --json > pub-deps.json
python3 - <<'PY'
import json
from pathlib import Path
data=json.loads(Path('pub-deps.json').read_text())
names={p.get('name','') for p in data.get('packages',[])}
suspicious={'providar','dioo','shrared_preferences'}
found=sorted(names & suspicious)
if found:
    print('Potential typosquatting candidates:', ', '.join(found))
    raise SystemExit(1)
print('No names from the local suspicious-name list found.')
PY
