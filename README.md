# Icon Theme Switcher

A small GTK 4 utility for GNOME that makes icon themes and folder colors switchable with a click.

It lists installed icon themes as cards with a live preview, applies a theme instantly through
`gsettings`, and exposes the folder-color palettes that many popular themes ship with. No terminal,
no GNOME Tweaks, no restart required for new windows.

## Features

- One-click icon theme switching, with previews and an **Active** marker.
- Folder-color picker with real folder previews for themes that support recoloring.
- Automatic detection of installed themes from the standard XDG icon directories.
- Shows user themes by default; a toggle reveals system-wide themes.
- Applies changes live through `org.gnome.desktop.interface icon-theme`.
- Restores a theme's original folder color with **Default**.
- Safe backups for themes whose default artwork is overwritten.
- Tiny dependency footprint: Python 3, PyGObject and GTK 4.
- Useful CLI for scripting alongside the GUI.

## Requirements

- GNOME (or another desktop that honors the GNOME `icon-theme` GSettings key)
- Python 3.8+
- PyGObject with GTK 4
- `gsettings`
- `gtk-update-icon-cache` (part of GTK; recommended)

Install the dependencies with your distribution's package manager:

```bash
# Debian / Ubuntu
sudo apt install python3-gi gir1.2-gtk-4.0 libglib2.0-bin

# Fedora
sudo dnf install python3-gobject gtk4

# Arch Linux
sudo pacman -S python-gobject gtk4
```

## Installation

Clone the repository and run the installer:

```bash
git clone https://github.com/wwwsayemsheikh007-ship-it/icon-theme-switcher.git
cd icon-theme-switcher
./install.sh
```

The installer puts the application in `~/.local/bin` and a desktop entry in
`~/.local/share/applications`, so it appears in the application grid.

For a system-wide installation:

```bash
sudo PREFIX=/usr/local ./install.sh
```

The install location can be changed with `PREFIX`; `XDG_DATA_HOME` is respected.

## Usage

### Graphical picker

Open **Icon Theme Switcher** from the application grid, or run:

```bash
icon-theme-switcher
```

Click a theme card to apply it. The folder-color bar at the bottom follows the active theme:
click a swatch to recolor that theme's folders, or click **Default** to restore the original color.

### Command line

```bash
icon-theme-switcher --list
icon-theme-switcher --set WhiteSur-dark
icon-theme-switcher --colors Papirus
icon-theme-switcher --set-color Papirus nordic
icon-theme-switcher --set-color Papirus default
icon-theme-switcher --version
```

`--list` marks the active theme with `*`. `--set-color` accepts `default` to undo a folder-color
change.

## Folder colors

Folder-color support is detected from the artwork a theme ships:

| Theme layout | Detected signature | Examples |
| --- | --- | --- |
| Color families | `folder-<color>.svg` plus `folder-<color>-<name>.svg` | Papirus, ePapirus, Suru++ |
| Color prefixes | `<color>-folder.svg` plus `<color>-folder-<name>.svg` | WhiteSur, Colloid, Nordzy |

Themes that do not ship color variants are shown as "not switchable" instead of offering controls
that would not work. Because detection is based on the files, forks and renamed variants of these
themes generally work too.

### Default and backups

- **Color-family themes** (Papirus, Suru++, …) use symlinks internally; selecting **Default**
  relinks the folders to the theme's own default color.
- **Color-prefix themes** (WhiteSur, Colloid, Nordzy, …) only ship alternate artwork, so the
  original files are copied to
  `$XDG_DATA_HOME/icon-theme-switcher/backups/` before the first change. **Default** restores
  them byte for byte.
- State is stored in `$XDG_CONFIG_HOME/icon-theme-switcher/folder-colors.json`.

Folder colors are applied to the installed theme in place. Reinstalling or updating a theme may
reset its folder color; simply pick the color again.

## How it works

- Icon themes are discovered in `$XDG_DATA_HOME/icons`, `~/.icons`, and every
  `$XDG_DATA_DIRS/icons` directory.
- Applying a theme writes `org.gnome.desktop.interface icon-theme`.
- Folder colors are implemented by pointing the theme's standard folder icons at its color
  variants, then refreshing the icon cache with `gtk-update-icon-cache`.
- No network access and no elevated privileges are required for a user installation.

## Troubleshooting

**The app does not appear in the application grid.**
Run `./install.sh` again, then log out and back in if the desktop database was not refreshed.
You can always launch it directly with `icon-theme-switcher`.

**Folder colors do not refresh in an open file manager.**
GTK caches icons per application. Reopen the file manager, or log out and back in. New windows
pick up the change immediately.

**A theme shows "not switchable".**
That theme does not include alternate folder artwork. Folder colors for it would require
installing a separate color variant from the theme's upstream project.

**A folder color looks inconsistent at very small icon sizes.**
Some themes only ship color variants for their scalable artwork. This is a limitation of the
theme, not of the switcher.

## Uninstalling

```bash
./uninstall.sh
```

To also delete settings and folder-color backups:

```bash
./uninstall.sh --purge
```

## Contributing

Issues and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT — see [LICENSE](LICENSE).
