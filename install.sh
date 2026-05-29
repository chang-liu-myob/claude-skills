#!/bin/bash

# VS Code Copilot Skills Installation Script
# This script helps you copy skills to your project

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo "================================================"
echo "  VS Code Copilot Skills Installation"
echo "================================================"
echo ""

# Ask for target project directory
read -p "Enter your project directory path (or press Enter for current directory): " PROJECT_DIR
PROJECT_DIR=${PROJECT_DIR:-$(pwd)}

# Verify project directory exists
if [ ! -d "$PROJECT_DIR" ]; then
    echo -e "${RED}Error: Directory '$PROJECT_DIR' does not exist${NC}"
    exit 1
fi

COPILOT_DIR="$PROJECT_DIR/.github/copilot"

echo ""
echo -e "${GREEN}Target directory: $PROJECT_DIR${NC}"
echo ""

# Create .github/copilot directory if it doesn't exist
mkdir -p "$COPILOT_DIR"
echo -e "${GREEN}✓ Created $COPILOT_DIR${NC}"

# Installation options
echo ""
echo "What would you like to install?"
echo "1. All skills (accessibility + design review + design)"
echo "2. Accessibility skills only"
echo "3. Design review (multi-agent) only"
echo "4. Specific skills (custom selection)"
echo "5. Cancel"
echo ""

read -p "Choose an option (1-5): " CHOICE

case $CHOICE in
    1)
        echo ""
        echo "Installing all skills..."
        cp -r "$SCRIPT_DIR/accessibility-skills-complete" "$COPILOT_DIR/"
        cp -r "$SCRIPT_DIR/cowork-agent-audit" "$COPILOT_DIR/"
        cp -r "$SCRIPT_DIR/design-skills" "$COPILOT_DIR/"
        echo -e "${GREEN}✓ All skills installed${NC}"
        ;;
    2)
        echo ""
        echo "Installing accessibility skills..."
        cp -r "$SCRIPT_DIR/accessibility-skills-complete" "$COPILOT_DIR/"
        echo -e "${GREEN}✓ Accessibility skills installed (33 skills)${NC}"
        ;;
    3)
        echo ""
        echo "Installing design review multi-agent system..."
        cp -r "$SCRIPT_DIR/cowork-agent-audit" "$COPILOT_DIR/"
        echo -e "${GREEN}✓ Design review agents installed${NC}"
        ;;
    4)
        echo ""
        echo "Available skill categories:"
        echo "  - accessibility-skills-complete/strategy"
        echo "  - accessibility-skills-complete/audit"
        echo "  - accessibility-skills-complete/audience"
        echo "  - accessibility-skills-complete/ethics"
        echo "  - accessibility-skills-complete/test"
        echo "  - accessibility-skills-complete/handoff"
        echo "  - cowork-agent-audit (multi-agent review)"
        echo "  - design-skills"
        echo ""
        echo "Example: To install specific skills, run:"
        echo "  cp -r $SCRIPT_DIR/accessibility-skills-complete/audit/accessibility-audit $COPILOT_DIR/"
        echo ""
        echo -e "${YELLOW}Custom installation cancelled. Use cp commands manually.${NC}"
        exit 0
        ;;
    5)
        echo ""
        echo -e "${YELLOW}Installation cancelled.${NC}"
        exit 0
        ;;
    *)
        echo ""
        echo -e "${RED}Invalid option. Installation cancelled.${NC}"
        exit 1
        ;;
esac

# Summary
echo ""
echo "================================================"
echo "  Installation Complete!"
echo "================================================"
echo ""
echo "Skills installed to: $COPILOT_DIR"
echo ""
echo "Next steps:"
echo "1. Open your project in VS Code"
echo "2. Open Copilot Chat (Cmd+I or Ctrl+I)"
echo "3. Try: @workspace list skills"
echo "4. Try: @workspace Use accessibility-audit to review [file]"
echo ""
echo "Documentation:"
echo "  - Quick Start: $SCRIPT_DIR/QUICKSTART.md"
echo "  - Full Guide: $SCRIPT_DIR/README.md"
echo "  - Migration Guide: $SCRIPT_DIR/MIGRATION.md"
echo ""
echo -e "${GREEN}Happy coding!${NC}"
echo ""
