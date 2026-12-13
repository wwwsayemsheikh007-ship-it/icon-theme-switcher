#!/usr/bin/env bash
# Uninstall Icon Theme Switcher.
#
#   ./uninstall.sh
#   ./uninstall.sh --purge     also remove settings and folder-color backups
#
set -euo pipefail

PREFIX="${PREFIX:-$HOME/.local}"
BINDIR="$PREFIX/bin"

if [[ "$PREFIX" == "$HOME/.local" ]]; then
    APPDIR="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
else
    APPDIR="$PREFIX/share/applications"
fi

rm -f "$BINDIR/icon-theme-switcher"
rm -f "$APPDIR/icon-theme-switcher.desktop"

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$APPDIR" >/dev/null 2>&1 || true
fi

if [[ "${1:-}" == "--purge" ]]; then
    rm -rf "${XDG_CONFIG_HOME:-$HOME/.config}/icon-theme-switcher"
    rm -rf "${XDG_DATA_HOME:-$HOME/.local/share}/icon-theme-switcher"
    echo "Removed settings and folder-color backups."
fi

echo "Icon Theme Switcher was uninstalled."
