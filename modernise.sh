#!/usr/bin/env bash
set -euo pipefail
W=/home/proart/projects/webgpu-profiler
cd "$W"
git checkout -B chore/modernise-test-toolchain
python3 - <<'PY'
p = 'package.json'
s = open(p).read()
s = s.replace('"jsdom": "^27.4.0"', '"jsdom": "^31.3.0"')
s = s.replace('"vitest": "^1.6.1"', '"vitest": "^5.1.2"')
s = s.replace('"@vitest/coverage-v8": "^1.6.1"', '"@vitest/coverage-v8": "^5.1.2"')
s = s.replace('"@vitest/ui": "^1.6.1"', '"@vitest/ui": "^5.1.2"')
open(p, 'w').write(s)
print('package.json updated')
PY
python3 - <<'PY'
p = '.github/workflows/ci-node.yml'
s = open(p).read()
old = "        node-version: ['20', '22']"
new = "        node-version: ['22', '24']"
assert old in s, 'matrix line not found'
s = s.replace(old, new)
open(p, 'w').write(s)
print('ci-node.yml matrix updated')
PY
grep -n 'node-version' .github/workflows/ci-node.yml
grep -n 'vitest\|jsdom' package.json