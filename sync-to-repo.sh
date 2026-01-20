#!/bin/bash
# sync-to-repo.sh - Sync dotfiles from current machine to this repo
# Usage: ./sync-to-repo.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR/configs"
FILES_LIST="$SCRIPT_DIR/files.txt"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== Syncing dotfiles to repo ===${NC}"
echo ""

# Create configs directory if not exists
mkdir -p "$CONFIG_DIR"

# Read files.txt and sync each file
while IFS= read -r file || [[ -n "$file" ]]; do
    # Skip empty lines and comments
    [[ -z "$file" || "$file" =~ ^[[:space:]]*# ]] && continue

    # Trim whitespace
    file=$(echo "$file" | xargs)

    src="$HOME/$file"
    dst="$CONFIG_DIR/$file"

    if [ -e "$src" ]; then
        # Create parent directory if needed
        mkdir -p "$(dirname "$dst")"

        # Copy file/directory
        if [ -d "$src" ]; then
            cp -r "$src" "$(dirname "$dst")/"
        else
            cp "$src" "$dst"
        fi
        echo -e "${GREEN}[OK]${NC} $file"
    else
        echo -e "${YELLOW}[SKIP]${NC} $file (not found)"
    fi
done < "$FILES_LIST"

echo ""
echo -e "${GREEN}Done!${NC} Now you can:"
echo "  cd $SCRIPT_DIR"
echo "  git add -A"
echo "  git commit -m 'Update dotfiles'"
echo "  git push"
