#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PREFIX="${PREFIX:-$HOME/.local}"
DESTINATION="$PREFIX/bin/piox"

mkdir -p "$(dirname "$DESTINATION")"
install -m 0755 "$SCRIPT_DIR/piox" "$DESTINATION"
printf 'Installed piox to %s\n' "$DESTINATION"
