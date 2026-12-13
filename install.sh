#!/usr/bin/env bash
# Install Icon Theme Switcher for the current user.
#
#   ./install.sh
#   PREFIX=/usr/local sudo ./install.sh
#
set -euo pipefail

SOURCE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PREFIX="${PREFIX:-$HOME/.local}"
BINDIR="$PREFIX/bin"

if [[ "$PREFIX" == "$HOME/.local" ]]; then
    APPDIR="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
else
    APPDIR="$PREFIX/share/applications"
fi

if ! command -v python3 >/dev/null 2>&1; then
    echo "error: python3 is required." >&2
    exit 1
fi

if ! python3 -c 'import gi; gi.require_version("Gtk", "4.0"); from gi.repository import Gtk' \
        >/dev/null 2>&1; then
    cat >&2 <<'EOF'
error: PyGObject with GTK 4 is required.

Install it with your distribution's package manager:
  Debian/Ubuntu : sudo apt install python3-gi gir1.2-gtk-4.0
  Fedora        : sudo dnf install python3-gobject gtk4
  Arch Linux    : sudo pacman -S python-gobject gtk4
EOF
    exit 1
fi

for tool in gsettings gtk-update-icon-cache; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "warning: '$tool' was not found; theme switching may not work correctly." >&2
    fi
done

install -d "$BINDIR" "$APPDIR"
install -m 0755 "$SOURCE_DIR/icon-theme-switcher" "$BINDIR/icon-theme-switcher"

sed "s|@EXEC@|$BINDIR/icon-theme-switcher|g" \
    "$SOURCE_DIR/data/icon-theme-switcher.desktop" \
    > "$APPDIR/icon-theme-switcher.desktop"
chmod 0644 "$APPDIR/icon-theme-switcher.desktop"

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$APPDIR" >/dev/null 2>&1 || true
fi

echo "Installed Icon Theme Switcher:"
echo "  $BINDIR/icon-theme-switcher"
echo "  $APPDIR/icon-theme-switcher.desktop"
echo
echo "Open it from the application grid, or run:"
echo "  icon-theme-switcher"

case ":$PATH:" in
    *":$BINDIR:"*) ;;
    *)
        echo
        echo "note: $BINDIR is not in your PATH."
        echo "      Add it to your shell configuration to use the command directly."
        ;;
esac
