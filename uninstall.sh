#!/usr/bin/env bash
set -euo pipefail

INSTALL_DIR="${PIOX_INSTALL_DIR:-$HOME/.local/bin}"
TARGET="$INSTALL_DIR/piox"

if [[ -e "$TARGET" ]]; then
    rm "$TARGET"
    echo "Removed $TARGET"
else
    echo "piox is not installed at $TARGET"
fi
