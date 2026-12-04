#!/bin/bash
#

VSCODE_CFGDIR=$HOME/.config/Code/User
VSCODIUM_CFGDIR=$HOME/.var/app/com.vscodium.codium/config/VSCodium/User
CFG=settings.json
SOURCE=settings.json

TARGET="$VSCODIUM_CFGDIR/$CFG"
EXPECTED_SOURCE="$DOTFILES/vscodium/$SOURCE"

if [ -L "$TARGET" ] && [ "$(readlink "$TARGET")" = "$EXPECTED_SOURCE" ]; then
  # Symlink already exists and points to the right file -> ignore and proceed
  :
elif [ ! -e "$VSCODIUM_CFGDIR/$CFG" ]; then
  mkdir -p "$VSCODIUM_CFGDIR"
  ln -s "$EXPECTED_SOURCE" "$TARGET"
else
  echo "\033[0;31m"
  echo "$VSCODIUM_CFGDIR/$CFG"
  echo "already exists, remove it for dotfile version symlink"
  echo "\033[0m"
fi
