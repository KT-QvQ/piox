#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

bash -n "$ROOT/bin/piox"
bash -n "$ROOT/install.sh"
bash -n "$ROOT/uninstall.sh"

output="$($ROOT/bin/piox --help)"
grep -q "piox build" <<<"$output"
grep -q "piox flash" <<<"$output"
grep -q "piox all" <<<"$output"
grep -q "piox monitor" <<<"$output"

version="$(PIOX_POWERSHELL=piox-missing-powershell $ROOT/bin/piox --version)"
grep -q "piox 0.3.0" <<<"$version"

echo "Smoke tests passed."
