#!/usr/bin/env bash
set -euo pipefail

SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="${PIOX_INSTALL_DIR:-$HOME/.local/bin}"
TARGET="$INSTALL_DIR/piox"

mkdir -p "$INSTALL_DIR"
install -m 0755 "$SOURCE_DIR/bin/piox" "$TARGET"

echo "Installed piox to $TARGET"
if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo "Add this directory to PATH:"
    echo "  export PATH=\"$INSTALL_DIR:\$PATH\""
fi
