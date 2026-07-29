#!/bin/bash
#

VSCODE_CFGDIR=$HOME/.config/Code/User
VSCODIUM_CFGDIR=$HOME/.var/app/com.vscodium.codium/config/VSCodium/User
CFG=settings.json
SOURCE=settings.json

if [ ! -e "$VSCODIUM_CFGDIR/$CFG" ]; then
  ln -sf "$DOTFILES/vscodium/$SOURCE" "$VSCODIUM_CFGDIR/$CFG"
else
  echo "$VSCODIUM_CFGDIR/$CFG already exists, remove it for "
  echo "replacing it with symlink version"
fi
