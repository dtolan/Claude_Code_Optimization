# Frequently Asked Questions (FAQ)

## General Questions

### What is the Claude Code Optimization Framework?

It's a collection of best practices, templates, and tools that help you use Claude Code more efficiently. The framework can reduce your token usage by 40-80%, saving you money and getting faster results.

### How much does it cost?

The framework is **completely free and open source** (MIT License). You only pay for your Claude Code usage, which this framework helps reduce.

### Do I need to be an expert to use this?

No! The framework is designed for all skill levels:
- **Beginners**: Use the minimal template and automated setup
- **Intermediate**: Customize the full templates to your needs
- **Experts**: Create custom commands, agents, and workflows

### Will this work with my existing projects?

Yes! The framework is designed to be non-invasive:
- User-level settings apply to all projects automatically
- Project-level settings are optional
- You can enable/disable features at any time

---

## Installation Questions

### How do I install this?

There are three ways:

**Option 1 (Easiest)**: Run the automated setup script
```bash
git clone https://github.com/dtolan/Claude_Code_Optimization
cd Claude_Code_Optimization
./setup.sh  # or .\setup.ps1 on Windows
```

**Option 2**: Manual installation following the README

**Option 3**: Pick and choose individual components

See [SETUP.md](../SETUP.md) for detailed instructions.

### Do I need to restart VS Code after installation?

**YES!** This is critical. Commands and configuration files are only loaded when VS Code starts. Close VS Code completely and reopen it.

### Where are the files installed?

- **User-level config**: `~/.claude/CLAUDE.md` (applies to all projects)
- **Settings**: `~/.claude/settings.json` (Plan Mode default)
- **Commands**: `~/.claude/commands/*.md` (slash commands)
- **Agents**: `~/.claude/agents/*.md` (subagents)

### Can I install this per-project instead of globally?

Yes! You can:
- Copy `project-CLAUDE.md` to your project root as `CLAUDE.md`
- Create a `.claude/commands/` directory in your project
- Project-level settings override user-level ones

### What if I already have a CLAUDE.md file?

The setup scripts will create backups before overwriting:
- Backup location: `~/.claude/CLAUDE.md.backup.[timestamp]`
- You can merge your custom settings with the framework

### Can I run the setup script multiple times?

**Yes! It's completely safe.**

The setup script:
- **Creates automatic backups** with timestamps before overwriting anything
- **Shows what's being updated** vs. what's new
- **Never deletes** your customizations (they're backed up)

**Common use cases:**
```bash
# Update to latest version
git pull origin main
./setup.sh --full

# Fix broken installation
./setup.sh --full

# Add missing components
./setup.sh --templates-only
```

**To restore a backup:**
```bash
# List backups
ls ~/.claude/*.backup.*

# Restore specific backup
cp ~/.claude/CLAUDE.md.backup.20251114-214245 ~/.claude/CLAUDE.md
```

### How do I update to the latest version?

```bash
# Pull latest changes
git pull origin main

# Re-run setup (creates backups automatically)
./setup.sh --full

# Restart VS Code
```

Your customizations are backed up before being replaced.

### How do I make Claude remember my Python/Node/tool paths?

**Problem:** Claude keeps forgetting which Python/Node/Java version to use.

**Solution:** Save tool paths to project CLAUDE.md

**Quick method:**
```bash
# In Claude Code
/configure-tool python C:\Python311\python.exe
```

**Interactive setup:**
```bash
/project-init
# Answer questions, saves everything to CLAUDE.md
```

**Manual method:**
1. Copy `templates/project-CLAUDE.md` to your project root
2. Edit "Runtime Environment & Tool Paths" section
3. Replace `[NOT_CONFIGURED]` with your tool paths:
   ```markdown
   ### Python
   ```bash
   C:\Python311\python.exe
   ```
   ```
4. Save and commit to git

**Result:**
- ✅ Claude reads CLAUDE.md every session
- ✅ Never asks for paths again
- ✅ Survives `/clear` and restarts
- ✅ Team gets same configuration

**Auto-recovery:**
If Claude encounters "command not found", it will:
1. Ask you for the correct path
2. Offer to save it to CLAUDE.md
3. Never ask again

### What if different projects use different Python versions?

**Each project has its own CLAUDE.md**, so different projects can use different tool versions.

**Example:**
- Project A: Uses Python 3.9 → `projectA/CLAUDE.md` specifies Python 3.9 path
- Project B: Uses Python 3.11 → `projectB/CLAUDE.md` specifies Python 3.11 path

Claude automatically uses the right version based on which project you're in.

---

## Usage Questions

### What is Plan Mode?

Plan Mode makes Claude research and create a plan before executing changes:

1. You ask Claude to do something
2. Claude researches (read-only)
3. Claude shows you a plan
4. You approve or refine
5. Claude executes the approved plan

This prevents costly mistakes and wrong directions.

### When should I use Plan Mode?

**Always use for:**
- Multi-file changes
- New features
- Refactoring
- Architecture decisions
- Debugging complex issues

**Skip Plan Mode for:**
- Single-line typo fixes
- Reading files
- Answering questions
- Simple explanations

### How do I disable Plan Mode temporarily?

Just tell Claude: "Work in auto mode for this session - execute directly without planning"

Or press `Shift+Tab` to toggle between modes.

### What do the slash commands do?

- `/optimize` - Analyzes your conversation for token waste
- `/review-quick` - Fast code review (security, bugs, performance)
- `/commit-semantic` - Generates semantic commit messages
- `/estimate-cost` - Shows token usage and costs
- `/setup-optimization` - Installs this framework

Type `/help` in Claude Code to see all available commands.

### How do I create my own commands?

1. Create a `.md` file in `~/.claude/commands/`
2. Add optional YAML frontmatter:
```markdown
---
description: What your command does
model: sonnet
---

Your command prompt here.
Use $ARGUMENTS for parameters.
```
3. Restart VS Code
4. Use with `/your-command-name`

See [commands/README.md](../commands/README.md) for examples.

---

## Optimization Questions

### How much will this save me?

Typical results:
- **Token reduction**: 40-80% per session
- **Cost savings**: $0.12-$0.20 per session
- **Annual savings**: $18+ for regular users

See [examples/before-and-after.md](../examples/before-and-after.md) for real examples.

### What causes high token usage?

Common issues:
1. **Wrong directions** - Starting work without planning (biggest waste)
2. **Context bloat** - Loading too many files unnecessarily
3. **Repeated reads** - Reading the same file multiple times
4. **Broad searches** - Searching entire codebase when specific path would work
5. **Not using `/clear`** - Keeping conversation context too long

### How do I know if I'm using too many tokens?

Use the `/estimate-cost` command to check your current session. Signs of high usage:
- Context window approaching limits
- Claude responses getting slower
- Many back-and-forth iterations
- Reading many files

### When should I use `/clear`?

Use `/clear` between distinct tasks or every 15-20 exchanges:
- ✅ After completing a feature
- ✅ When switching to unrelated task
- ✅ After `/estimate-cost` shows high usage
- ✅ When context feels "polluted"

**Don't use `/clear`:**
- ❌ In middle of ongoing work
- ❌ Right after asking a follow-up question
- ❌ When Claude needs previous context

### Which model should I use?

**Haiku** (Fastest, Cheapest):
- Simple tasks
- Quick validation
- Planning phases
- Batch operations

**Sonnet** (Default, Balanced):
- Most development work
- Code reviews
- Implementation
- Standard debugging

**Opus** (Powerful, Expensive):
- Critical architecture decisions
- Complex debugging when Sonnet fails
- High-stakes production fixes

The framework guides Claude to choose automatically.

---

## Troubleshooting

### Commands aren't showing up in Claude Code

**#1 cause**: Forgot to restart VS Code
1. Close VS Code completely (quit the application)
2. Reopen VS Code
3. Start Claude Code
4. Type `/help` to verify

Still not working? Check:
- Files are in `~/.claude/commands/`
- Files have `.md` extension
- Files aren't empty or corrupted

### Plan Mode isn't activating

Check your settings:
```bash
cat ~/.claude/settings.json  # Mac/Linux
type %USERPROFILE%\.claude\settings.json  # Windows
```

Should contain:
```json
{
  "permissions": {
    "defaultMode": "plan"
  }
}
```

Manual activation: Press `Shift+Tab` twice in Claude Code.

### Claude isn't using the optimization rules

1. Verify CLAUDE.md is loaded: Type `/memory` in Claude Code
2. Check file location:
   ```bash
   ls ~/.claude/CLAUDE.md  # Mac/Linux
   dir %USERPROFILE%\.claude\CLAUDE.md  # Windows
   ```
3. Make sure file isn't too large (should be under 5,000 tokens)
4. Restart VS Code after creating/editing

### I'm still using too many tokens

Common fixes:
1. **Be more specific** - Instead of "fix the bug", say "fix the login button issue in src/auth/LoginForm.tsx"
2. **Use Plan Mode** - Prevents wrong directions (biggest token waste)
3. **Use `/clear` more often** - Reset between tasks
4. **Limit file reads** - "Only look at src/auth/" instead of whole codebase
5. **Batch operations** - Ask Claude to do multiple things in one message

### Can I see my actual token usage?

Use `/estimate-cost` command for session estimates. For exact usage:
- Check Claude Code's built-in metrics
- Use `/usage` command (if available)
- Review your Anthropic dashboard

---

## Customization Questions

### Can I modify the templates?

Absolutely! The templates are starting points:
- Edit `~/.claude/CLAUDE.md` to match your preferences
- Add project-specific rules to project-root `CLAUDE.md`
- Create custom commands for your workflow
- Share your improvements with the community!

### Should I commit CLAUDE.md to git?

**User-level** (`~/.claude/CLAUDE.md`): No, this is personal

**Project-level** (`project-root/CLAUDE.md`): **Yes!**
- Helps teammates use consistent practices
- Documents project-specific conventions
- Onboards new team members faster

### How do I customize for my tech stack?

Edit your `~/.claude/CLAUDE.md` or project `CLAUDE.md`:

```markdown
## Tech Stack Preferences
- Frontend: React with TypeScript
- Backend: Python FastAPI
- Database: PostgreSQL
- Testing: pytest + React Testing Library

## Code Style
- Use functional components
- Prefer type safety
- Always write tests
```

### Can I use this with multiple Claude accounts?

Yes! The settings are per-user on your machine:
- Each user has their own `~/.claude/` directory
- Settings don't sync between machines
- You'll need to install on each machine you use

---

## Advanced Questions

### What are subagents?

Subagents are specialized AI assistants that run in isolated contexts:
- `code-reviewer` - Security and quality reviews
- `cost-optimizer` - Token usage analysis
- `test-helper` - Test generation and validation

They prevent "context pollution" in your main conversation.

### How do MCP servers work with this?

MCP (Model Context Protocol) servers extend Claude's capabilities. This framework is compatible with all MCP servers. The optimization principles apply regardless of which servers you use.

### Can I contribute improvements?

Yes! See [CONTRIBUTING.md](../CONTRIBUTING.md):
- Report issues
- Submit templates
- Share commands/agents
- Improve documentation
- Add examples

### Is there a community?

- **Issues**: [GitHub Issues](https://github.com/dtolan/Claude_Code_Optimization/issues)
- **Discussions**: [GitHub Discussions](https://github.com/dtolan/Claude_Code_Optimization/discussions)
- **PRs Welcome**: See contributing guidelines

### How do I stay updated?

- **Star the repo** on GitHub for updates
- **Watch releases** for new versions
- **Check CHANGELOG.md** for changes
- Run `/setup-optimization` to reinstall latest version

---

## Still Have Questions?

- 📖 Read the [full README](../README.md)
- 🔧 Check [SETUP.md](../SETUP.md) for installation help
- 💬 Ask in [GitHub Discussions](https://github.com/dtolan/Claude_Code_Optimization/discussions)
- 🐛 Report issues at [GitHub Issues](https://github.com/dtolan/Claude_Code_Optimization/issues)

---

**Can't find your question here?** [Open an issue](https://github.com/dtolan/Claude_Code_Optimization/issues/new) and we'll add it!
