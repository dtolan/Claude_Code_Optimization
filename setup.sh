#!/bin/bash
# Claude Code Optimization Framework - Setup Script (Mac/Linux)
# Version 1.0.0

# Colors
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
GRAY='\033[0;37m'
WHITE='\033[1;37m'
NC='\033[0m' # No Color

# Parse arguments
FULL=false
COMMANDS_ONLY=false
TEMPLATES_ONLY=false
YES=false

while [[ "$#" -gt 0 ]]; do
    case $1 in
        --full) FULL=true ;;
        --commands-only) COMMANDS_ONLY=true ;;
        --templates-only) TEMPLATES_ONLY=true ;;
        --yes|-y) YES=true ;;
        *) echo "Unknown parameter: $1"; exit 1 ;;
    esac
    shift
done

echo -e "${CYAN}Claude Code Optimization Framework v1.0.0${NC}"
echo "============================================================"
echo ""

# Get script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
COMMANDS_SOURCE="$SCRIPT_DIR/commands"
TEMPLATES_SOURCE="$SCRIPT_DIR/templates"
AGENTS_SOURCE="$SCRIPT_DIR/agents"

CLAUDE_DIR="$HOME/.claude"
COMMANDS_TARGET="$CLAUDE_DIR/commands"
AGENTS_TARGET="$CLAUDE_DIR/agents"

# Check if source directories exist
if [ ! -d "$COMMANDS_SOURCE" ]; then
    echo -e "${RED}Error: Commands directory not found${NC}"
    echo -e "${YELLOW}Please run this script from the repository root.${NC}"
    exit 1
fi

# Create .claude directory if needed
if [ ! -d "$CLAUDE_DIR" ]; then
    echo -e "${YELLOW}Creating .claude directory: $CLAUDE_DIR${NC}"
    mkdir -p "$CLAUDE_DIR"
fi

# Determine what to install
INSTALL_COMMANDS=false
INSTALL_TEMPLATES=false
INSTALL_AGENTS=false

if [ "$COMMANDS_ONLY" = true ]; then
    INSTALL_COMMANDS=true
elif [ "$TEMPLATES_ONLY" = true ]; then
    INSTALL_TEMPLATES=true
elif [ "$FULL" = true ]; then
    INSTALL_COMMANDS=true
    INSTALL_TEMPLATES=true
    INSTALL_AGENTS=true
else
    # Interactive mode
    echo -e "${CYAN}What would you like to install?${NC}"
    echo ""
    echo "  1. Commands only (slash commands like /optimize)"
    echo "  2. Templates only (CLAUDE.md optimization rules)"
    echo "  3. Full installation (commands + templates + agents)"
    echo ""

    if [ "$YES" = true ]; then
        choice="3"
    else
        read -p "Enter choice (1-3) [default: 3]: " choice
        choice=${choice:-3}
    fi

    case $choice in
        1) INSTALL_COMMANDS=true ;;
        2) INSTALL_TEMPLATES=true ;;
        3)
            INSTALL_COMMANDS=true
            INSTALL_TEMPLATES=true
            INSTALL_AGENTS=true
            ;;
        *)
            echo -e "${RED}Invalid choice. Exiting.${NC}"
            exit 1
            ;;
    esac
fi

echo ""
COMPONENTS_INSTALLED=0

# Install Commands
if [ "$INSTALL_COMMANDS" = true ]; then
    echo -e "${CYAN}Installing slash commands...${NC}"

    if [ ! -d "$COMMANDS_TARGET" ]; then
        mkdir -p "$COMMANDS_TARGET"
    fi

    COMMAND_COUNT=0
    for file in "$COMMANDS_SOURCE"/*.md; do
        filename=$(basename "$file")

        # Skip README.md
        if [ "$filename" == "README.md" ]; then
            continue
        fi

        target_path="$COMMANDS_TARGET/$filename"
        command_name="${filename%.md}"

        if [ -f "$target_path" ]; then
            echo -e "  ${YELLOW}[UPDATE]${NC} $command_name"
        else
            echo -e "  ${GREEN}[NEW]${NC}    $command_name"
        fi

        cp "$file" "$target_path"
        ((COMMAND_COUNT++))
    done

    echo -e "  ${GREEN}Installed $COMMAND_COUNT commands${NC}"
    ((COMPONENTS_INSTALLED++))
    echo ""
fi

# Install Templates
if [ "$INSTALL_TEMPLATES" = true ]; then
    echo -e "${CYAN}Installing optimization templates...${NC}"

    USER_CLAUDE="$CLAUDE_DIR/CLAUDE.md"
    SETTINGS_JSON="$CLAUDE_DIR/settings.json"

    # Backup existing CLAUDE.md if it exists
    if [ -f "$USER_CLAUDE" ]; then
        timestamp=$(date +%Y%m%d-%H%M%S)
        backup_path="$USER_CLAUDE.backup.$timestamp"
        cp "$USER_CLAUDE" "$backup_path"
        echo -e "  ${YELLOW}[BACKUP]${NC} Existing CLAUDE.md -> $backup_path"
    fi

    # Install user-CLAUDE.md
    USER_TEMPLATE="$TEMPLATES_SOURCE/user-CLAUDE.md"
    if [ -f "$USER_TEMPLATE" ]; then
        cp "$USER_TEMPLATE" "$USER_CLAUDE"
        echo -e "  ${GREEN}[INSTALL]${NC} CLAUDE.md (user-level optimization rules)"
    fi

    # Backup existing settings.json if it exists
    if [ -f "$SETTINGS_JSON" ]; then
        timestamp=$(date +%Y%m%d-%H%M%S)
        backup_path="$SETTINGS_JSON.backup.$timestamp"
        cp "$SETTINGS_JSON" "$backup_path"
        echo -e "  ${YELLOW}[BACKUP]${NC} Existing settings.json -> $backup_path"
    fi

    # Install settings.json
    SETTINGS_TEMPLATE="$TEMPLATES_SOURCE/settings.json"
    if [ -f "$SETTINGS_TEMPLATE" ]; then
        cp "$SETTINGS_TEMPLATE" "$SETTINGS_JSON"
        echo -e "  ${GREEN}[INSTALL]${NC} settings.json (Plan Mode enabled)"
    fi

    ((COMPONENTS_INSTALLED++))
    echo ""
fi

# Install Agents
if [ "$INSTALL_AGENTS" = true ]; then
    echo -e "${CYAN}Installing subagents...${NC}"

    if [ -d "$AGENTS_SOURCE" ]; then
        if [ ! -d "$AGENTS_TARGET" ]; then
            mkdir -p "$AGENTS_TARGET"
        fi

        AGENT_COUNT=0
        for file in "$AGENTS_SOURCE"/*.md; do
            filename=$(basename "$file")

            # Skip README.md
            if [ "$filename" == "README.md" ]; then
                continue
            fi

            target_path="$AGENTS_TARGET/$filename"
            agent_name="${filename%.md}"

            if [ -f "$target_path" ]; then
                echo -e "  ${YELLOW}[UPDATE]${NC} $agent_name"
            else
                echo -e "  ${GREEN}[NEW]${NC}    $agent_name"
            fi

            cp "$file" "$target_path"
            ((AGENT_COUNT++))
        done

        echo -e "  ${GREEN}Installed $AGENT_COUNT agents${NC}"
        ((COMPONENTS_INSTALLED++))
    fi
    echo ""
fi

# Summary
echo -e "${CYAN}============================================================${NC}"
echo -e "${GREEN}Installation Complete!${NC}"
echo -e "${CYAN}============================================================${NC}"
echo ""

if [ "$INSTALL_COMMANDS" = true ]; then
    echo -e "${CYAN}Slash Commands Installed:${NC}"
    echo "  /optimize          - Analyze token efficiency"
    echo "  /review-quick      - Fast code review"
    echo "  /commit-semantic   - Generate commit messages"
    echo "  /estimate-cost     - Estimate token costs"
    echo ""
fi

if [ "$INSTALL_TEMPLATES" = true ]; then
    echo -e "${CYAN}Optimization Rules Installed:${NC}"
    echo "  CLAUDE.md          - User-level optimization (~40-80% savings)"
    echo "  settings.json      - Plan Mode enabled by default"
    echo ""
fi

if [ "$INSTALL_AGENTS" = true ]; then
    echo -e "${CYAN}Subagents Installed:${NC}"
    echo "  code-reviewer      - Security & quality review"
    echo "  cost-optimizer     - Token usage analysis"
    echo "  test-helper        - Test generation"
    echo ""
fi

echo -e "${CYAN}Installation Location:${NC}"
echo -e "${GRAY}  $CLAUDE_DIR${NC}"
echo ""

echo -e "${YELLOW}IMPORTANT: Restart Required${NC}"
echo -e "${YELLOW}============================================================${NC}"
echo -e "${YELLOW}To enable these changes, you MUST:${NC}"
echo -e "${YELLOW}  1. Close VS Code completely (Code -> Quit)${NC}"
echo -e "${YELLOW}  2. Reopen VS Code${NC}"
echo -e "${YELLOW}  3. Start Claude Code${NC}"
echo -e "${YELLOW}============================================================${NC}"
echo ""

echo -e "${CYAN}Next Steps:${NC}"
echo "  1. Restart VS Code (critical!)"
if [ "$INSTALL_COMMANDS" = true ]; then
    echo "  2. Type /help to see your new commands"
fi
if [ "$INSTALL_TEMPLATES" = true ]; then
    echo "  3. Type /memory to verify CLAUDE.md is loaded"
fi
echo "  4. Try /optimize to analyze your conversations"
echo ""
echo -e "${GRAY}📚 Documentation: https://github.com/dtolan/Claude_Code_Optimization${NC}"
echo ""

# Usage help
if [ "$YES" = false ] && [ "$FULL" = false ] && [ "$COMMANDS_ONLY" = false ] && [ "$TEMPLATES_ONLY" = false ]; then
    echo -e "${GRAY}Tip: For automated installation, use:${NC}"
    echo -e "${GRAY}  ./setup.sh --full           # Install everything${NC}"
    echo -e "${GRAY}  ./setup.sh --commands-only  # Just commands${NC}"
    echo ""
fi
