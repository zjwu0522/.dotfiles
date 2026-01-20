#!/bin/bash
# sync-from-repo.sh - Deploy dotfiles from repo to current machine
# Usage: ./sync-from-repo.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR/configs"
FILES_LIST="$SCRIPT_DIR/files.txt"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d_%H%M%S)"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== Deploying dotfiles from repo ===${NC}"
echo ""

# Create backup directory
mkdir -p "$BACKUP_DIR"
echo -e "${BLUE}Backup directory: $BACKUP_DIR${NC}"
echo ""

# Read files.txt and deploy each file
while IFS= read -r file || [[ -n "$file" ]]; do
    # Skip empty lines and comments
    [[ -z "$file" || "$file" =~ ^[[:space:]]*# ]] && continue

    # Trim whitespace
    file=$(echo "$file" | xargs)

    src="$CONFIG_DIR/$file"
    dst="$HOME/$file"

    if [ -e "$src" ]; then
        # Backup existing file if it exists
        if [ -e "$dst" ]; then
            mkdir -p "$(dirname "$BACKUP_DIR/$file")"
            cp -r "$dst" "$BACKUP_DIR/$file"
            echo -e "${YELLOW}[BACKUP]${NC} $file"
        fi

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
        echo -e "${YELLOW}[SKIP]${NC} $file (not in repo)"
    fi
done < "$FILES_LIST"

echo ""
echo -e "${GREEN}Done!${NC}"
echo ""
echo -e "${BLUE}Next steps:${NC}"
echo "  1. Run: source ~/.bashrc"
echo "  2. If Oh-My-Bash is not installed, run:"
echo "     bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/ohmybash/oh-my-bash/master/tools/install.sh)\""
echo "  3. Create ~/.bashrc_local for machine-specific settings (API keys, etc.)"
