#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -euo pipefail

# Register the installed NCV viewer as the default NetCDF application.
# Run from the environment in which ncv is installed. No sudo is needed.

if ! NCV_BIN="$(type -P ncv)"; then
    echo "Error: ncv not found. Activate its environment or install it." >&2
    exit 1
fi

# Keep the environment-specific executable path without resolving symlinks.
NCV_BIN="$(realpath -s -- "$NCV_BIN")"

if ! command -v xdg-mime >/dev/null 2>&1; then
    echo "Error: xdg-mime is missing. Install xdg-utils." >&2
    exit 1
fi

# Escape characters for the desktop entry's quoted Exec argument.
NCV_EXEC="${NCV_BIN//\\/\\\\\\\\}"
NCV_EXEC="${NCV_EXEC//\"/\\\\\"}"
NCV_EXEC="${NCV_EXEC//\$/\\\\\$}"
NCV_EXEC="${NCV_EXEC//\`/\\\\\`}"
NCV_EXEC="${NCV_EXEC//%/%%}"

APP_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
DESKTOP_FILE="$APP_DIR/ncv.desktop"
mkdir -p "$APP_DIR"

cat >"$DESKTOP_FILE" <<EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=NCV - NetCDF Viewer
Comment=View and explore NetCDF datasets
Exec="$NCV_EXEC" -- %F
Icon=applications-science
Terminal=false
Categories=Science;
MimeType=application/x-netcdf;
StartupNotify=true
EOF

if command -v desktop-file-validate >/dev/null 2>&1; then
    desktop-file-validate "$DESKTOP_FILE"
fi

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$APP_DIR"
fi

xdg-mime default ncv.desktop application/x-netcdf

DEFAULT_APP="$(xdg-mime query default application/x-netcdf)"
echo "NCV executable: $NCV_BIN"
echo "Desktop entry:  $DESKTOP_FILE"
echo "Default viewer: ${DEFAULT_APP:-not set}"

if [[ "$DEFAULT_APP" != "ncv.desktop" ]]; then
    echo "The desktop did not confirm the requested default." >&2
    exit 1
fi

echo "NetCDF files now open with NCV for the current user."
