# 🚀 Claude Code Optimization Framework

**Version 1.1.0** | [Changelog](CHANGELOG.md) | [GitHub](https://github.com/dtolan/Claude_Code_Optimization)

> Save 40-90% on tokens, work faster, and get better results from Claude Code

## 🎯 What is this?

This is a **plug-and-play optimization framework** for Claude Code that makes your AI coding assistant cheaper, faster, and more effective. Think of it as a "best practices settings pack" that teaches Claude how to work efficiently with your projects.

## 💰 Why should you care?

**Real Impact:**
- 💵 **Save 40-90% on token costs** (typical savings: $0.30+ per session)
- ⚡ **Get answers faster** with focused, efficient responses
- ✅ **Better code quality** through structured planning
- 🎯 **Fewer mistakes** by planning before executing
- 🛠️ **16 powerful slash commands** for common workflows

**Example:**
```
Without optimization: 100,000 tokens = $0.30 per session
With optimization:     20,000 tokens = $0.06 per session
Annual savings (100 sessions): ~$24+
```

## 🆕 Who is this for?

- ✅ **Beginners** - Just getting started with Claude Code
- ✅ **Experienced users** - Want to optimize their workflow
- ✅ **Teams** - Need consistent best practices
- ✅ **Cost-conscious developers** - Want to maximize their subscription value

**Zero experience with Claude Code?** No problem! We explain everything from scratch.

---

## 🚀 Quick Start (Choose Your Path)

### ⭐ Option 1: Automated Setup (Recommended - 30 seconds)

Clone the repository and run the setup script:

**Windows (PowerShell):**
```powershell
git clone https://github.com/dtolan/Claude_Code_Optimization
cd Claude_Code_Optimization
.\setup.ps1
```

**Mac/Linux:**
```bash
git clone https://github.com/dtolan/Claude_Code_Optimization
cd Claude_Code_Optimization
./setup.sh
```

**⚠️ IMPORTANT:** After setup completes, **restart VS Code** (close and reopen completely) to enable the commands!

The script will:
1. ✅ Install commands, templates, and agents
2. ✅ Backup existing configurations
3. ✅ Show you what was installed
4. ✅ Remind you to restart VS Code

**Verify installation:**
```bash
.\verify.ps1    # Windows
./verify.sh     # Mac/Linux
```

**That's it!** ✅

> 📘 **Detailed setup instructions:** See [SETUP.md](SETUP.md) for troubleshooting and manual installation

---

### 🔄 Updating & Re-running Setup

**Good news: Setup scripts are safe to run multiple times!**

#### What Happens When You Re-run

✅ **Automatic Backups** - Your customizations are saved before being replaced:
- `CLAUDE.md.backup.20251114-214245` (timestamped)
- `settings.json.backup.20251114-214245`

✅ **Smart Updates** - Shows what's new vs. updated:
```
[UPDATE] optimize          ← Existing file updated
[NEW]    new-command       ← Newly added file
```

✅ **No Data Loss** - All your custom settings are backed up

#### Common Use Cases

**Update to latest version:**
```bash
git pull origin main
./setup.sh --full    # or .\setup.ps1 -Full
```

**Fix broken installation:**
```bash
./setup.sh --full    # Reinstalls everything
```

**Add missing components:**
```bash
./setup.sh --templates-only    # Just add templates
```

#### Restore from Backup

**Windows:**
```powershell
# List backups
dir $env:USERPROFILE\.claude\*.backup.*

# Restore
copy "$env:USERPROFILE\.claude\CLAUDE.md.backup.20251114-214245" "$env:USERPROFILE\.claude\CLAUDE.md"
```

**Mac/Linux:**
```bash
# List backups
ls ~/.claude/*.backup.*

# Restore
cp ~/.claude/CLAUDE.md.backup.20251114-214245 ~/.claude/CLAUDE.md
```

---

### 📋 Option 2: Manual Installation (5 minutes)

**Step 1: Copy the user template**

This file works across ALL your projects.

**Windows:**
```bash
# In PowerShell
curl https://raw.githubusercontent.com/dtolan/Claude_Code_Optimization/main/templates/user-CLAUDE.md -o $env:USERPROFILE\.claude\CLAUDE.md
```

**Mac/Linux:**
```bash
curl https://raw.githubusercontent.com/dtolan/Claude_Code_Optimization/main/templates/user-CLAUDE.md -o ~/.claude/CLAUDE.md
```

**Step 2: Copy the settings file**

This enables Plan Mode by default (plans before executing).

**Windows:**
```bash
curl https://raw.githubusercontent.com/dtolan/Claude_Code_Optimization/main/templates/settings.json -o $env:USERPROFILE\.claude\settings.json
```

**Mac/Linux:**
```bash
curl https://raw.githubusercontent.com/dtolan/Claude_Code_Optimization/main/templates/settings.json -o ~/.claude/settings.json
```

**Step 3: Verify installation**

Open Claude Code and type:
```
/memory
```

You should see your new CLAUDE.md file loaded! ✅

---

### 🎨 Option 3: Pick and Choose

**Not sure what you need?** Install components individually:

| Component | What it does | Installation |
|-----------|-------------|--------------|
| **User CLAUDE.md** | Optimization rules for all projects | [See Option 2](#-option-2-manual-installation-5-minutes) |
| **Project CLAUDE.md** | Project-specific context | Copy [project-CLAUDE.md](templates/project-CLAUDE.md) to your project root |
| **Slash Commands** | Custom shortcuts like `/optimize` | Copy [commands/](commands/) to `~/.claude/commands/` |
| **Subagents** | Specialized AI assistants | Copy [agents/](agents/) to `~/.claude/agents/` |
| **Plan Mode Default** | Always plan before executing | Copy [settings.json](templates/settings.json) to `~/.claude/settings.json` |

---

## 📚 What Did I Just Install?

### 🔧 User-Level CLAUDE.md (`~/.claude/CLAUDE.md`)

**What it does:** Persistent instructions that apply to EVERY project you work on with Claude.

**What's included:**
- ✅ Token optimization rules (use efficient tools, batch operations)
- ✅ Model selection guidance (when to use Haiku vs Sonnet vs Opus)
- ✅ Communication preferences (concise, technical responses)
- ✅ Default Plan Mode workflow (plan first, execute after approval)
- ✅ Best practices for prompting and task management

**Real-world impact:** This single file can reduce your token usage by 40-60%.

**You can customize it!** Edit `~/.claude/CLAUDE.md` to match your preferences.

---

### ⚙️ Settings.json (`~/.claude/settings.json`)

**What it does:** Configures Claude Code to default to Plan Mode.

**What is Plan Mode?**
- 🤔 Claude **plans** what to do (read-only research)
- 📋 Shows you the plan and asks for approval
- ✅ Only executes after you approve
- 🔄 Resets for each new task

**Why this saves tokens:**
- Prevents wrong directions (biggest token waste)
- Catches overengineering before execution
- Focuses context on what matters
- Reduces iteration cycles by 30-70%

**When to skip Plan Mode:** Simple tasks like "fix this typo" or "read this file" - just ask Claude to proceed directly.

---

### 📝 Project-Level CLAUDE.md (Optional)

**What it does:** Project-specific context that overrides user-level settings.

**Use this for:**
- Project tech stack and architecture
- Build/test/deploy commands
- Team coding conventions
- Important file locations

**Installation:** Copy [templates/project-CLAUDE.md](templates/project-CLAUDE.md) to your project root.

---

### ⚡ Slash Commands (Optional but Powerful!)

**What they do:** Custom shortcuts for common tasks with massive token savings.

**16 commands organized by category:**

**📊 Context Management:**
- `/context-status` - Monitor context usage (saves 10K+ tokens)
- `/save-checkpoint` - Save progress for resuming (saves 5-10K tokens)
- `/clear-smart` - Smart context reset (saves 80-90% rebuild cost)

**🔍 Project Intelligence:**
- `/analyze-project` - Rapid architecture discovery (84% token reduction)
- `/setup-project-context` - Initialize project conventions (67% reduction)

**⚡ Workflow Acceleration:**
- `/plan-work` - Interactive task breakdown (85-95% reduction)
- `/decide-approach` - Technical decision analysis (90%+ reduction)

**✅ Quality & Diagnostics:**
- `/quick-diagnose` - Fast error diagnosis (92% reduction)
- `/pre-commit-check` - Pre-commit quality checks (95% reduction)

**🛠️ Setup & Configuration:**
- `/configure-tool` - Persist tool paths (solves #1 frustration)
- `/project-init` - Interactive project setup wizard

**📈 Optimization:**
- `/optimize` - Analyze conversation efficiency
- `/estimate-cost` - Show token usage and costs

**🔄 Development Workflow:**
- `/review-quick` - Fast code review
- `/commit-semantic` - Generate semantic commits
- `/setup-optimization` - Install/update framework

**Installation:** Copy [commands/](commands/) to `~/.claude/commands/`

**Learn more:** See [commands/README.md](commands/README.md) for detailed documentation

---

### 🤖 Subagents (Optional)

**What they do:** Specialized AI assistants with isolated contexts (prevents main conversation pollution).

**Available agents:**
- `code-reviewer` - Security, quality, and maintainability review
- `cost-optimizer` - Analyzes and suggests token optimizations
- `test-helper` - Generates and validates tests

**Installation:** Copy [agents/](agents/) to `~/.claude/agents/`

---

## 🎓 Understanding the Basics

### What are Tokens?

**Simple analogy:** Tokens are like words (roughly 4 characters = 1 token). Every message you send and every response Claude gives uses tokens.

**Why it matters:** You pay for tokens. The Sonnet model costs $3 per million input tokens and $15 per million output tokens.

**How optimization helps:** By being more efficient, you use fewer tokens for the same work.

---

### What's the Difference Between Models?

| Model | Cost | Speed | When to Use |
|-------|------|-------|-------------|
| **Haiku** | $ | ⚡⚡⚡ | Simple tasks, quick validation, batch operations |
| **Sonnet** | $$ | ⚡⚡ | **Most work** - balanced speed and capability |
| **Opus** | $$$$$ | ⚡ | Critical decisions, complex architecture, debugging |

**Pro tip:** The framework automatically guides Claude to use Haiku for planning and Sonnet for execution, maximizing efficiency.

---

### What is Plan Mode vs Auto Mode?

**Plan Mode (Recommended for complex tasks):**
1. You ask Claude to do something
2. Claude researches and creates a plan (read-only)
3. Claude shows you the plan
4. You approve or refine
5. Claude executes the approved plan

**Auto Mode (Good for simple tasks):**
1. You ask Claude to do something
2. Claude does it immediately
3. You review the results

**This framework defaults to Plan Mode** because it prevents costly mistakes and wrong directions.

---

## 💡 Usage Examples

### Your First Optimization

**Before optimization:**
```
You: "Add user authentication"
Claude: *reads 50 files, starts implementing OAuth, realizes wrong approach,
        restarts with JWT, takes 120,000 tokens*
```

**After optimization:**
```
You: "Add user authentication"
Claude: *Plan Mode active*
        "I'll research your current auth setup and propose an approach.

        Plan:
        1. Review existing user model
        2. Identify: OAuth vs JWT vs session-based
        3. Propose implementation strategy
        4. Get your approval

        This will use ~5,000 tokens for planning.
        Approve to continue?"

You: "Approved"
Claude: *executes efficiently, 45,000 tokens total*
```

**Savings: 75,000 tokens (~$0.22)** ✅

---

### Common Scenarios

#### Scenario 1: Debugging an Issue

**Without framework:**
```
"Fix the login bug"
→ Claude reads entire codebase, tries multiple approaches
→ 80,000 tokens
```

**With framework:**
```
"The login button isn't working - plan the debug approach"
→ Claude plans: check console errors, review event handlers, inspect API calls
→ You approve focused approach
→ 25,000 tokens
```

---

#### Scenario 2: Adding a Feature

**Without framework:**
```
"Add dark mode"
→ Claude immediately starts coding
→ Realizes approach doesn't match existing theme system
→ Restarts
→ 100,000 tokens
```

**With framework:**
```
"Add dark mode"
→ Plan Mode: Claude researches existing theme implementation
→ Proposes CSS variables approach matching current setup
→ You approve
→ Executes correctly first try
→ 40,000 tokens
```

---

## 🔧 Customization Guide

### Adjusting Your CLAUDE.md

Your `~/.claude/CLAUDE.md` file controls how Claude works across ALL projects.

**To edit:**
```bash
# Use your favorite editor
code ~/.claude/CLAUDE.md    # VS Code
nano ~/.claude/CLAUDE.md    # Terminal editor
notepad %USERPROFILE%\.claude\CLAUDE.md    # Windows
```

**Common customizations:**

1. **Change communication style:**
```markdown
## Communication Preferences
- Keep responses concise and technical
- Use bullet points for clarity
- Always explain trade-offs
```

2. **Add your tech stack preferences:**
```markdown
## Tech Stack Preferences
- Frontend: React with TypeScript
- Backend: Node.js with Express
- Database: PostgreSQL
- Testing: Jest + React Testing Library
```

3. **Set code style conventions:**
```markdown
## Code Style
- Use functional components in React
- 2-space indentation
- Prefer const over let
- Always use TypeScript strict mode
```

**Pro tip:** Keep it under 5,000 tokens (roughly 2-3 pages). Everything in CLAUDE.md is loaded into every conversation.

---

### When to Use Plan Mode vs Direct Execution

**Always use Plan Mode for:**
- ✅ Multi-file changes
- ✅ New features
- ✅ Refactoring
- ✅ Architecture decisions
- ✅ Debugging complex issues
- ✅ Anything you're unsure about

**Skip Plan Mode (just ask directly) for:**
- ❌ Single-line typo fixes
- ❌ Reading files
- ❌ Answering questions
- ❌ Simple explanations
- ❌ Following up on an approved plan

**How to skip:** Just say "Go ahead and..." or "Directly..."

---

## 📊 Measuring Your Savings

### Built-in Commands

Track your optimization impact:

```bash
# See current session usage
/usage

# Estimate costs
/cost

# View context window usage
/context
```

### Expected Results

After installing this framework, typical users see:

| Metric | Before | After | Improvement |
|--------|--------|-------|-------------|
| Tokens per session | 100K | 40K | 60% reduction |
| Cost per session | $0.30 | $0.12 | 60% savings |
| Mistakes/rework | High | Low | Fewer iterations |
| Time to solution | Longer | Shorter | Faster results |

---

## 🆘 Troubleshooting

### "I don't see my CLAUDE.md loaded"

**Check installation:**
```bash
# Mac/Linux
ls -la ~/.claude/CLAUDE.md

# Windows
dir %USERPROFILE%\.claude\CLAUDE.md
```

**Verify with Claude:**
```
/memory
```

You should see your CLAUDE.md file listed.

---

### "Plan Mode isn't activating"

**Check your settings:**
```bash
# Mac/Linux
cat ~/.claude/settings.json

# Windows
type %USERPROFILE%\.claude\settings.json
```

Should contain:
```json
{
  "permissions": {
    "defaultMode": "plan"
  }
}
```

**Manual activation:** Press `Shift+Tab` twice in Claude Code.

---

### "I want to disable Plan Mode for a session"

Just tell Claude:
```
"Work in auto mode for this session - execute directly without planning"
```

Or press `Shift+Tab` to toggle.

---

### "Claude is using too many tokens even with optimization"

**Common causes:**

1. **CLAUDE.md is too large** (should be under 5,000 tokens)
   - Remove generic advice
   - Keep only project-specific info
   - Use `@references` for large docs

2. **Not using `/clear` between tasks**
   - Reset context every 15-20 exchanges
   - Command: `/clear`

3. **Reading too many files**
   - Be specific: "Only look at src/auth/"
   - Use targeted grep: "Search for 'login' in components"

4. **Wrong model selection**
   - Use Haiku for simple tasks
   - Reserve Opus for critical decisions

---

## 🚀 Going Further

### Advanced Features

Once you're comfortable with basics, explore:

- **[Custom Slash Commands](docs/workflow-patterns.md#custom-slash-commands)** - Build your own shortcuts
- **[Subagent Workflows](docs/workflow-patterns.md#subagent-patterns)** - Parallel AI assistants
- **[MCP Server Integration](docs/workflow-patterns.md#mcp-servers)** - Connect external tools
- **[Hooks for Automation](docs/workflow-patterns.md#hooks)** - Auto-format, test, commit

### Deep Dive Documentation

- 🎓 [What is Claude Code?](docs/what-is-claude-code.md) - Absolute beginner guide
- ❓ [FAQ](docs/faq.md) - Common questions and answers
- 📋 [Plan Mode Guide](docs/plan-mode-guide.md) - When and how to use
- 🔧 [Workflow Patterns](docs/workflow-patterns.md) - Advanced commands, agents, MCP, hooks
- 📝 [Quick Reference](docs/quick-reference.md) - Cheat sheet

### Example Library

- 📚 [Before & After Examples](examples/before-and-after.md) - Real optimization cases with token savings

---

## 🤝 Contributing

Found a better optimization technique? Want to add examples? Contributions are welcome!

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## 📄 License

MIT License - use this freely in your projects!

See [LICENSE](LICENSE) for details.

---

## 🌟 Support

- 🐛 **Issues:** [GitHub Issues](https://github.com/dtolan/Claude_Code_Optimization/issues)
- 💬 **Discussions:** [GitHub Discussions](https://github.com/dtolan/Claude_Code_Optimization/discussions)
- 📧 **Questions:** Open an issue with the `question` label

---

## 📈 Star History

If this framework helps you, consider starring the repo! ⭐

It helps others discover these optimizations.

---

## 🎉 Quick Wins Checklist

After installation, you should have:

- ✅ CLAUDE.md file in `~/.claude/`
- ✅ Plan Mode enabled by default
- ✅ Token usage reduced by 40%+
- ✅ Better, more focused responses
- ✅ Fewer mistakes and rework
- ✅ Clear approval process before execution

**Not seeing these benefits?** Check the [Troubleshooting](#-troubleshooting) section or [open an issue](https://github.com/dtolan/Claude_Code_Optimization/issues).

---

**Happy optimizing! 🚀**
