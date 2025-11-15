# Setup Guide - Claude Code Optimization Framework

This guide helps you install the custom slash commands for Claude Code.

## Quick Setup (Recommended)

### Windows

1. Open PowerShell in the repository directory
2. Run the setup script:
   ```powershell
   .\setup.ps1
   ```

### Mac/Linux

1. Open Terminal in the repository directory
2. Run the setup script:
   ```bash
   ./setup.sh
   ```

## ⚠️ CRITICAL: Restart Required

**After running the setup script, you MUST restart VS Code for the commands to work!**

### How to Restart VS Code:
1. **Close VS Code completely** (not just the window - quit the application)
   - Windows: File → Exit
   - Mac: Code → Quit VS Code (⌘+Q)
2. **Reopen VS Code**
3. **Start Claude Code**

Commands are **only loaded when VS Code starts**. They will NOT appear until you restart.

## Verification

After restarting VS Code, verify the installation:

1. Open Claude Code
2. Type `/help` to see all available commands
3. You should see these new commands:
   - `/optimize`
   - `/review-quick`
   - `/commit-semantic`
   - `/estimate-cost`
   - `/setup-optimization`

## What Gets Installed

The setup script can install:
- **Commands** - 5 slash commands (`/optimize`, `/review-quick`, etc.)
- **Templates** - `CLAUDE.md` and `settings.json` (optimization rules)
- **Agents** - 3 subagents (`code-reviewer`, `cost-optimizer`, `test-helper`)

By default (`./setup.sh` without options), you'll be asked what to install.

**Options:**
- `--full` - Install everything (recommended)
- `--commands-only` - Just slash commands
- `--templates-only` - Just CLAUDE.md and settings.json
- `--yes` / `-y` - Non-interactive mode

## Re-running Setup (Safe!)

**The setup script is safe to run multiple times.**

### What Happens When You Re-run

1. **Automatic Backups** - Existing configurations are backed up with timestamps:
   ```
   CLAUDE.md.backup.20251114-214245
   settings.json.backup.20251114-214245
   ```

2. **Smart Updates** - You'll see what's being updated vs. newly added:
   ```
   [UPDATE] optimize          ← Already exists, updating
   [NEW]    new-command       ← New file being added
   ```

3. **No Data Loss** - Your customizations are preserved in backups

### Common Use Cases

**Update to latest version:**
```bash
git pull origin main
./setup.sh --full
```

**Fix broken installation:**
```bash
./setup.sh --full    # Reinstalls everything safely
```

**Add missing components:**
```bash
# Already have commands, want templates too
./setup.sh --templates-only
```

### Restore from Backup

**Windows:**
```powershell
# List available backups
dir $env:USERPROFILE\.claude\*.backup.*

# Restore specific backup
copy "$env:USERPROFILE\.claude\CLAUDE.md.backup.20251114-214245" "$env:USERPROFILE\.claude\CLAUDE.md"
```

**Mac/Linux:**
```bash
# List available backups
ls ~/.claude/*.backup.*

# Restore specific backup
cp ~/.claude/CLAUDE.md.backup.20251114-214245 ~/.claude/CLAUDE.md
```

## Installation Locations

### Windows
```
C:\Users\[YourUsername]\.claude\commands\
```

### Mac/Linux
```
~/.claude/commands/
```

## Troubleshooting

### Commands not showing up?

**#1 Most Common Issue: Forgot to restart VS Code**
- Commands only load at VS Code startup
- Close VS Code **completely** and reopen
- Just reloading the window is NOT enough

### Still not working?

1. **Verify files are in the correct location:**

   Windows (PowerShell):
   ```powershell
   dir $env:USERPROFILE\.claude\commands
   ```

   Mac/Linux:
   ```bash
   ls ~/.claude/commands/
   ```

   You should see 5 `.md` files.

2. **Check file permissions:**

   Mac/Linux:
   ```bash
   chmod 644 ~/.claude/commands/*.md
   ```

3. **Check for errors in Claude Code:**
   - Open Claude Code
   - Look for any error messages about loading commands

4. **Try manual installation:**

   Windows (PowerShell):
   ```powershell
   mkdir $env:USERPROFILE\.claude\commands -ErrorAction SilentlyContinue
   Copy-Item commands\*.md $env:USERPROFILE\.claude\commands\ -Force
   ```

   Mac/Linux:
   ```bash
   mkdir -p ~/.claude/commands
   cp commands/*.md ~/.claude/commands/
   ```

   Then **restart VS Code**.

## Manual Installation

If the setup script doesn't work, you can manually copy the files:

1. Navigate to your home directory's `.claude/commands/` folder
   - Create it if it doesn't exist

2. Copy these files from the `commands/` directory:
   - `optimize.md`
   - `review-quick.md`
   - `commit-semantic.md`
   - `estimate-cost.md`
   - `setup-optimization.md`

3. **Restart VS Code** (close and reopen completely)

## Using the Commands

After installation and restart:

```
/optimize
```
Analyzes current conversation for token waste and suggests optimizations.

```
/review-quick src/myfile.ts
```
Performs fast code review focusing on security, bugs, and performance.

```
/commit-semantic
```
Generates semantic commit message from git changes.

```
/estimate-cost
```
Shows estimated token usage and cost for current session.

```
/setup-optimization
```
Installs the full optimization framework from GitHub.

## Need Help?

- 📖 Read [commands/README.md](commands/README.md) for detailed command usage
- 🐛 Report issues at [GitHub Issues](https://github.com/dtolan/Claude_Code_Optimization/issues)
- 💬 Ask questions in [GitHub Discussions](https://github.com/dtolan/Claude_Code_Optimization/discussions)

## Remember

**Commands only work after restarting VS Code!**

This is the #1 reason commands don't show up. Always restart after installation.
