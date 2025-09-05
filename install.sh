#!/bin/bash

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}Installing Claude Catalog Designer Template...${NC}"

# Create Claude templates directory if it doesn't exist
TEMPLATE_DIR="$HOME/.claude/templates"
mkdir -p "$TEMPLATE_DIR"

# Download template directly from GitHub
TEMPLATE_URL="https://raw.githubusercontent.com/lsctdc-maker/claude-catalog/main/templates/catalog-designer.md"

# Download the template file
if curl -fsSL "$TEMPLATE_URL" -o "$TEMPLATE_DIR/catalog-designer.md"; then
    echo -e "${GREEN}✅ Catalog Designer template installed successfully!${NC}"
    echo -e "${GREEN}📁 Location: $TEMPLATE_DIR/catalog-designer.md${NC}"
    echo ""
    echo "Usage:"
    echo "  claude --template catalog-designer \"Your design task\""
    echo ""
    echo "Example:"
    echo "  claude --template catalog-designer \"Create a product catalog layout\""
else
    echo -e "${RED}❌ Failed to download template${NC}"
    exit 1
fi
