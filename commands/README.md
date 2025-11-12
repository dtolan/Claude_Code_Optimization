# Custom Slash Commands

These are reusable slash commands that optimize common workflows.

## Installation

Copy these files to your `~/.claude/commands/` directory:

**Windows:**
```bash
# Create directory if it doesn't exist
mkdir $env:USERPROFILE\.claude\commands -ErrorAction SilentlyContinue

# Copy commands
cp commands\*.md $env:USERPROFILE\.claude\commands\
```

**Mac/Linux:**
```bash
# Create directory if it doesn't exist
mkdir -p ~/.claude/commands

# Copy commands
cp commands/*.md ~/.claude/commands/
```

## Available Commands

### `/optimize`
**What it does:** Analyzes the current conversation for token efficiency opportunities.

**Use when:**
- Conversation feels expensive
- Want to check token usage
- Looking for optimization opportunities

**Example:**
```
/optimize
```

---

### `/review-quick`
**What it does:** Performs a fast code review focused on critical issues (security, bugs, performance).

**Use when:**
- Need quick validation before committing
- Want to catch critical issues
- Don't need comprehensive review

**Example:**
```
/review-quick src/auth/login.ts
```

---

### `/commit-semantic`
**What it does:** Generates a semantic commit message from current changes.

**Use when:**
- Ready to commit but want proper formatting
- Following semantic commit conventions
- Need help writing clear commit messages

**Example:**
```
/commit-semantic
```

---

### `/estimate-cost`
**What it does:** Estimates token usage and cost for the current session.

**Use when:**
- Want to track spending
- Deciding whether to continue or `/clear`
- Monitoring optimization impact

**Example:**
```
/estimate-cost
```

---

### `/setup-optimization`
**What it does:** Installs this optimization framework from GitHub.

**Use when:**
- First-time setup
- Installing on a new machine
- Updating to latest version

**Example:**
```
/setup-optimization
```

---

## Creating Your Own Commands

1. Create a `.md` file in `~/.claude/commands/`
2. Add optional YAML frontmatter:
```markdown
---
description: Brief explanation for /help
model: sonnet
---

Your command prompt here.
```

3. Use in Claude Code: `/your-command-name`

**Tips:**
- Use `$ARGUMENTS` for all passed arguments
- Use `$1`, `$2` for positional arguments
- Keep commands focused and single-purpose
- Add clear descriptions for discoverability

---

## Troubleshooting

**Commands not showing up?**

1. Check file location:
   ```bash
   ls ~/.claude/commands/     # Mac/Linux
   dir %USERPROFILE%\.claude\commands\  # Windows
   ```

2. Verify file extension is `.md`

3. Restart Claude Code

**Command not working as expected?**

1. Check the command file for syntax errors
2. Ensure YAML frontmatter is properly formatted
3. Test with simple arguments first

---

## Command Best Practices

1. **Start simple** - Begin with basic commands, expand as needed
2. **Document well** - Add descriptions so you remember what they do
3. **Keep focused** - One command = one purpose
4. **Version control** - Save project-specific commands in `.claude/commands/`
5. **Share with team** - Commit project commands to git

---

**Need more examples?** Check the [Claude Code documentation](https://code.claude.com/docs/) for advanced command patterns.
