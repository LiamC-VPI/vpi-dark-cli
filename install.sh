#!/usr/bin/env bash
set -euo pipefail
mkdir -p "$HOME/.local/bin"
cp -f "$(dirname "$0")/vpi-dark" "$HOME/.local/bin/vpi-dark"
chmod +x "$HOME/.local/bin/vpi-dark"
echo "Installed vpi-dark to $HOME/.local/bin/vpi-dark"
