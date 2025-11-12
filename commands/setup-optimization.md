---
description: Install Claude Code optimization framework from GitHub
model: sonnet
---

Install the Claude Code Optimization Framework from the GitHub repository.

## Installation Process

1. **Fetch repository contents**
   - Download templates, commands, agents, and docs
   - From: https://github.com/yourusername/Claude_Code_Optimization

2. **Backup existing configs**
   - Check for existing ~/.claude/CLAUDE.md
   - Check for existing ~/.claude/settings.json
   - Create backups if they exist

3. **Install user-level configuration**
   - Copy user-CLAUDE.md to ~/.claude/CLAUDE.md
   - Copy settings.json to ~/.claude/settings.json (Plan Mode default)

4. **Install optional components** (ask user first)
   - Slash commands to ~/.claude/commands/
   - Subagents to ~/.claude/agents/

5. **Verify installation**
   - Check files are in place
   - Test with `/memory` command
   - Confirm Plan Mode is enabled

## Installation Steps

```
📦 Installing Claude Code Optimization Framework

Step 1: Downloading templates...
  ✅ user-CLAUDE.md
  ✅ settings.json
  ✅ commands/ (5 files)
  ✅ agents/ (3 files)

Step 2: Checking for existing configs...
  ⚠️  Found existing ~/.claude/CLAUDE.md
  📁 Creating backup: ~/.claude/CLAUDE.md.backup.[timestamp]

Step 3: Installing configurations...
  ✅ Installed: ~/.claude/CLAUDE.md
  ✅ Installed: ~/.claude/settings.json

Step 4: Installing optional components...
  Would you like to install slash commands? (recommended)
  Would you like to install subagents? (recommended)

Step 5: Verification...
  ✅ Files installed correctly
  ✅ Plan Mode enabled
  ✅ Ready to use!

🎉 Installation Complete!

What's Installed:
  • User-level optimization rules (all projects)
  • Plan Mode default (plans before executing)
  • 5 custom slash commands (/optimize, /review-quick, etc.)
  • 3 specialized subagents (reviewer, optimizer, tester)

Next Steps:
  1. Try: /memory (view your new config)
  2. Try: /optimize (analyze this conversation)
  3. Read: https://github.com/yourusername/Claude_Code_Optimization

Expected Impact:
  💰 40-80% reduction in token usage
  ⚡ Faster, more focused responses
  ✅ Better code quality through planning

Your existing configs are backed up at:
  ~/.claude/CLAUDE.md.backup.[timestamp]
```

## Backup Strategy

Before overwriting any existing files:

1. Check if file exists
2. Create backup with timestamp: `filename.backup.YYYY-MM-DD-HHMMSS`
3. Inform user of backup location
4. Proceed with installation

## User Choices

Ask before:
- Overwriting existing CLAUDE.md (if custom)
- Installing commands (optional)
- Installing agents (optional)
- Changing settings.json (if exists)

Allow:
- "Install all" - full installation
- "Install minimal" - just CLAUDE.md and settings
- "Custom" - choose components

## Error Handling

If installation fails:
- Restore from backups
- Inform user of specific failure
- Provide manual installation instructions

## After Installation

Suggest:
1. Review the new CLAUDE.md to customize
2. Try `/optimize` on current conversation
3. Test Plan Mode with a simple task
4. Read documentation for advanced features

## Manual Installation Alternative

If automatic installation fails, provide exact commands:

**Windows:**
```powershell
# Download and install
curl https://raw.githubusercontent.com/yourusername/Claude_Code_Optimization/main/templates/user-CLAUDE.md -o $env:USERPROFILE\.claude\CLAUDE.md
curl https://raw.githubusercontent.com/yourusername/Claude_Code_Optimization/main/templates/settings.json -o $env:USERPROFILE\.claude\settings.json
```

**Mac/Linux:**
```bash
# Download and install
curl https://raw.githubusercontent.com/yourusername/Claude_Code_Optimization/main/templates/user-CLAUDE.md -o ~/.claude/CLAUDE.md
curl https://raw.githubusercontent.com/yourusername/Claude_Code_Optimization/main/templates/settings.json -o ~/.claude/settings.json
```

## Note

This command can be re-run to update to the latest version of the framework.
