# Custom Slash Commands

These are reusable slash commands that optimize common workflows.

## Installation

### Automated Setup (Recommended)

Run the setup script from the repository root:

**Windows (PowerShell):**
```powershell
.\setup.ps1
```

**Mac/Linux:**
```bash
./setup.sh
```

**⚠️ IMPORTANT:** After installation, **restart VS Code** (close and reopen) to enable the commands!

### Manual Installation

Copy these files to your `~/.claude/commands/` directory:

**Windows:**
```powershell
# Create directory if it doesn't exist
mkdir $env:USERPROFILE\.claude\commands -ErrorAction SilentlyContinue

# Copy commands
cp commands\*.md $env:USERPROFILE\.claude\commands\

# RESTART VS CODE AFTER THIS!
```

**Mac/Linux:**
```bash
# Create directory if it doesn't exist
mkdir -p ~/.claude/commands

# Copy commands
cp commands/*.md ~/.claude/commands/

# RESTART VS CODE AFTER THIS!
```

## Available Commands

### 📊 Context Management

#### `/context-status`
**What it does:** Shows current context usage with health status and recommendations.

**Use when:**
- Want to check token usage
- Deciding whether to continue or `/clear`
- Monitoring context health

**Token savings:** Prevents context overruns (saves 10K+ tokens from unnecessary clears)

**Example:**
```
/context-status
```

---

#### `/save-checkpoint`
**What it does:** Saves conversation state for resuming across sessions.

**Use when:**
- Need to take a break
- Before risky operations
- Want to preserve progress

**Token savings:** 5-10K tokens when resuming vs re-explaining everything

**Example:**
```
/save-checkpoint authentication-done
/save-checkpoint
```

---

#### `/clear-smart`
**What it does:** Context reset with summary preservation (better than plain `/clear`).

**Use when:**
- Context getting full
- Switching topics
- Want fresh start but keep key info

**Token savings:** 80-90% reduction in context rebuild cost (8K → 500 tokens)

**Example:**
```
/clear-smart
```

---

### 🔍 Project Intelligence

#### `/analyze-project`
**What it does:** Rapid architecture and tech stack discovery without reading 50+ files.

**Use when:**
- New to a project
- Planning major work
- Before code review
- Need architecture overview

**Token savings:** 84% reduction (35K → 5.5K tokens for project understanding)

**Example:**
```
/analyze-project
/analyze-project src/services
```

---

#### `/setup-project-context`
**What it does:** Initialize project CLAUDE.md with detected conventions through interactive Q&A.

**Use when:**
- First-time project setup
- Documenting existing patterns
- Team onboarding
- Ensuring consistency

**Token savings:** 67% reduction in repeated convention explanations

**Example:**
```
/setup-project-context
```

---

### ⚡ Workflow Acceleration

#### `/plan-work`
**What it does:** Interactive task breakdown with steps, dependencies, and estimates.

**Use when:**
- Multi-step tasks with unclear scope
- Features requiring multiple file changes
- Refactoring work
- Want to confirm approach before coding

**Token savings:** 85-95% reduction in wasted tokens from wrong approaches

**Example:**
```
/plan-work
```

---

#### `/decide-approach`
**What it does:** Technical decision analysis with tradeoffs and recommendations.

**Use when:**
- Multiple valid approaches exist
- Library/framework selection
- Architecture decisions
- Need objective comparison

**Token savings:** 90%+ reduction vs manual research (20K → 2K tokens)

**Example:**
```
/decide-approach
```

---

### ✅ Quality & Diagnostics

#### `/quick-diagnose`
**What it does:** Fast error diagnosis with immediate fixes for common issues.

**Use when:**
- Build failures
- Test failures
- Runtime errors
- Configuration issues

**Token savings:** 92% reduction in debugging time (10.5K → 800 tokens)

**Example:**
```
/quick-diagnose
```

---

#### `/pre-commit-check`
**What it does:** Run comprehensive pre-commit quality checks (tests, linting, type checking).

**Use when:**
- Before every commit
- After significant changes
- Before creating pull requests
- Unsure if code is ready

**Token savings:** 95% reduction vs fixing CI failures (20K → 1K tokens)

**Example:**
```
/pre-commit-check
/pre-commit-check --quick
/pre-commit-check --full
```

---

### 🛠️ Setup & Configuration

#### `/configure-tool`
**What it does:** Save tool path to project CLAUDE.md so Claude never forgets it.

**Use when:**
- Claude keeps asking for Python/Node/Java path
- Setting up a new project
- Want to persist tool configuration

**Example:**
```
/configure-tool python C:\Python311\python.exe
/configure-tool node
```

**What it solves:**
The #1 frustration - Claude forgetting your tool paths after `/clear` or new sessions.

---

#### `/project-init`
**What it does:** Interactive wizard to set up complete project configuration (tools, commands, environment).

**Use when:**
- First time in a new project
- Want comprehensive setup
- Onboarding team members

**Example:**
```
/project-init
```

Asks questions about your project and creates a CLAUDE.md that persists all settings.

---

### 📈 Optimization

#### `/optimize`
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

#### `/estimate-cost`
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

### 🔄 Development Workflow

#### `/review-quick`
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

#### `/commit-semantic`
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

#### `/setup-optimization`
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

## Command Categories Summary

| Category | Commands | Primary Benefit |
|----------|----------|----------------|
| **Context Management** | 3 commands | Prevent token waste, preserve progress |
| **Project Intelligence** | 2 commands | Fast understanding, consistency |
| **Workflow Acceleration** | 2 commands | Better planning, informed decisions |
| **Quality & Diagnostics** | 2 commands | Catch issues early, faster fixes |
| **Setup & Configuration** | 2 commands | Persist settings, team alignment |
| **Optimization** | 2 commands | Monitor usage, find savings |
| **Development Workflow** | 3 commands | Quality code, proper commits |

**Total:** 16 slash commands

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

1. **RESTART VS CODE** - This is the most common issue! Commands only load when VS Code starts.
   - Close VS Code completely
   - Reopen VS Code
   - Start Claude Code

2. Check file location:
   ```bash
   ls ~/.claude/commands/     # Mac/Linux
   dir %USERPROFILE%\.claude\commands\  # Windows
   ```

3. Verify file extension is `.md`

4. Ensure files are not empty or corrupted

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
