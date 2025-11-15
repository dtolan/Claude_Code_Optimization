#!/bin/bash
# Claude Code Optimization Framework - Verification Script (Mac/Linux)
# Version 1.0.0

# Colors
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
GRAY='\033[0;37m'
NC='\033[0m'

echo -e "${CYAN}Claude Code Optimization Framework - Installation Verification${NC}"
echo "======================================================================"
echo ""

CLAUDE_DIR="$HOME/.claude"
COMMANDS_DIR="$CLAUDE_DIR/commands"
AGENTS_DIR="$CLAUDE_DIR/agents"
CLAUDE_MD="$CLAUDE_DIR/CLAUDE.md"
SETTINGS_JSON="$CLAUDE_DIR/settings.json"

PASSED_CHECKS=0
FAILED_CHECKS=0

function check_pass {
    echo -e " ${GREEN}✅ $1${NC}"
    if [ -n "$2" ]; then
        echo -e "${GRAY}    $2${NC}"
    fi
    ((PASSED_CHECKS++))
}

function check_fail {
    echo -e " ${RED}❌ $1${NC}"
    if [ -n "$2" ]; then
        echo -e "${YELLOW}    $2${NC}"
    fi
    ((FAILED_CHECKS++))
}

# Check 1: .claude directory exists
if [ -d "$CLAUDE_DIR" ]; then
    check_pass ".claude directory" "$CLAUDE_DIR"
else
    check_fail ".claude directory" "Directory not found. Run setup script."
fi

echo ""

# Check 2: Commands directory
if [ -d "$COMMANDS_DIR" ]; then
    COMMAND_COUNT=$(find "$COMMANDS_DIR" -name "*.md" -type f | wc -l)
    if [ "$COMMAND_COUNT" -gt 0 ]; then
        check_pass "Slash commands" "$COMMAND_COUNT commands found"

        # List commands
        for cmd in "$COMMANDS_DIR"/*.md; do
            if [ -f "$cmd" ]; then
                filename=$(basename "$cmd" .md)
                echo -e "${GRAY}      /$filename${NC}"
            fi
        done
    else
        check_fail "Slash commands" "No command files found"
    fi
else
    check_fail "Slash commands" "Commands directory not found"
fi

echo ""

# Check 3: CLAUDE.md
if [ -f "$CLAUDE_MD" ]; then
    FILE_SIZE=$(wc -c < "$CLAUDE_MD")
    TOKEN_ESTIMATE=$((FILE_SIZE / 4))
    check_pass "CLAUDE.md (optimization rules)" "~$TOKEN_ESTIMATE tokens"

    if [ "$TOKEN_ESTIMATE" -gt 10000 ]; then
        echo -e "${YELLOW}    ⚠️  File is large. Consider using minimal template.${NC}"
    fi
else
    check_fail "CLAUDE.md (optimization rules)" "File not found. Run: ./setup.sh --full"
fi

echo ""

# Check 4: settings.json
if [ -f "$SETTINGS_JSON" ]; then
    if grep -q '"defaultMode".*:.*"plan"' "$SETTINGS_JSON"; then
        check_pass "Plan Mode configuration" "Enabled by default"
    else
        check_fail "Plan Mode configuration" "Not configured or set to different mode"
    fi
else
    check_fail "settings.json" "File not found. Run: ./setup.sh --full"
fi

echo ""

# Check 5: Agents
if [ -d "$AGENTS_DIR" ]; then
    AGENT_COUNT=$(find "$AGENTS_DIR" -name "*.md" -type f | wc -l)
    if [ "$AGENT_COUNT" -gt 0 ]; then
        check_pass "Subagents" "$AGENT_COUNT agents found"

        # List agents
        for agent in "$AGENTS_DIR"/*.md; do
            if [ -f "$agent" ]; then
                filename=$(basename "$agent" .md)
                echo -e "${GRAY}      $filename${NC}"
            fi
        done
    else
        check_fail "Subagents" "No agent files found"
    fi
else
    check_fail "Subagents" "Agents directory not found (optional)"
fi

echo ""
echo -e "${CYAN}======================================================================${NC}"

# Summary
echo ""
echo -e "${CYAN}Verification Summary:${NC}"
echo -e "  ${GREEN}Passed: $PASSED_CHECKS${NC}"
if [ "$FAILED_CHECKS" -gt 0 ]; then
    echo -e "  ${RED}Failed: $FAILED_CHECKS${NC}"
else
    echo -e "  ${GREEN}Failed: $FAILED_CHECKS${NC}"
fi
echo ""

if [ "$FAILED_CHECKS" -eq 0 ]; then
    echo -e "${GREEN}🎉 All checks passed!${NC}"
    echo ""
    echo -e "${YELLOW}⚠️  IMPORTANT: Have you restarted VS Code?${NC}"
    echo -e "${YELLOW}   Commands only work after VS Code restart!${NC}"
    echo ""
    echo -e "${CYAN}Next steps:${NC}"
    echo "  1. Restart VS Code if you haven't already"
    echo "  2. Type /help in Claude Code to see commands"
    echo "  3. Type /memory to verify CLAUDE.md is loaded"
    echo "  4. Try /optimize to test optimization"
else
    echo -e "${YELLOW}⚠️  Some checks failed.${NC}"
    echo ""
    echo -e "${CYAN}To fix:${NC}"
    echo "  Run: ./setup.sh --full"
    echo "  Then restart VS Code"
fi

echo ""
echo -e "${GRAY}📚 Documentation: https://github.com/dtolan/Claude_Code_Optimization${NC}"
echo ""
