#!/usr/bin/env bash
# ~/.dotfiles/install.sh


set -euo pipefail

DOTFILES="$HOME/.dotfiles"
EXTERNAL_REPO="https://github.com/taiyoson2742/neo-trogfetch.git"
EXTERNAL_DIR="$HOME/neo-trogfetch"
EXTERNAL_SCRIPT="$EXTERNAL_DIR/neo-trogfetch"

#setup for neo-trogfetch
if [[ ! -d "$EXTERNAL_DIR" ]]; then
    git clone "$EXTERNAL_REPO" "$EXTERNAL_DIR"
else
    echo "$EXTERNAL_DIR already exists, skipping clone"
fi

if [[ -f "$EXTERNAL_SCRIPT" ]]; then
    chmod +x "$EXTERNAL_SCRIPT"
else
    echo "install.sh: $EXTERNAL_SCRIPT not found" >&2
    exit 1
fi

SOURCE="$DOTFILES/bashrc"
TARGET="$HOME/.bashrc"

if [[ ! -f "$SOURCE" ]]; then
    echo "install.sh: $SOURCE not found" >&2
    exit 1
fi

# Back up an existing real file (not a symlink)
if [[ -e "$TARGET" && ! -L "$TARGET" ]]; then
    echo "Backing up existing $TARGET -> $TARGET.bak"
    mv "$TARGET" "$TARGET.bak"
fi

# Create/replace the symlink
ln -sfn "$SOURCE" "$TARGET"
echo "Linked $TARGET -> $SOURCE"

