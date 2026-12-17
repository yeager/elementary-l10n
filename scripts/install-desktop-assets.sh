#!/bin/sh
# Install desktop launchers and matching icons into a prefix or package root.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
destination="${DESTDIR:-}${PREFIX:-/usr/local}"
install -Dm644 "$root/data/icons/se.danielnylander.TranslationStatus.svg" "$destination/share/icons/hicolor/scalable/apps/se.danielnylander.TranslationStatus.svg"
install -Dm644 "$root/data/se.danielnylander.TranslationStatus.desktop" "$destination/share/applications/se.danielnylander.TranslationStatus.desktop"
