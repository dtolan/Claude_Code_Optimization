---
description: Browse and search all available optimization commands
model: haiku
version: 1.1.0
---

Browse all available Claude Code optimization commands with descriptions, categories, and token savings.

## Purpose

Make it easy to discover what commands are available without reading documentation. Search by category, filter by savings potential, and find the right command for your task.

## Process

```
🔍 Discover Commands
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Total Commands: 17

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📊 CONTEXT MANAGEMENT (3 commands)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

/context-status
  Shows current context usage with health status
  Token savings: 10K+ tokens (prevents overruns)
  Use when: Need to check context health
  Example: /context-status

/save-checkpoint
  Saves conversation state for resuming later
  Token savings: 5-10K tokens (vs re-explaining)
  Use when: Taking a break, before risky changes
  Example: /save-checkpoint my-checkpoint

/clear-smart
  Context reset with summary preservation
  Token savings: 80-90% rebuild cost reduction
  Use when: Context full, switching topics
  Example: /clear-smart

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🔍 PROJECT INTELLIGENCE (2 commands)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

/analyze-project
  Rapid architecture and tech stack discovery
  Token savings: 84% reduction (35K → 5.5K)
  Use when: New project, planning work
  Example: /analyze-project src/

/setup-project-context
  Initialize project CLAUDE.md with conventions
  Token savings: 67% reduction in repeated explanations
  Use when: First-time setup, team onboarding
  Example: /setup-project-context

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
⚡ WORKFLOW ACCELERATION (2 commands)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

/plan-work
  Interactive task breakdown with dependencies
  Token savings: 85-95% reduction (vs wrong approach)
  Use when: Multi-step tasks, unclear scope
  Example: /plan-work

/decide-approach
  Technical decision analysis with tradeoffs
  Token savings: 90%+ reduction (20K → 2K)
  Use when: Multiple options, need comparison
  Example: /decide-approach

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ QUALITY & DIAGNOSTICS (2 commands)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

/quick-diagnose
  Fast error diagnosis with immediate fixes
  Token savings: 92% reduction (10.5K → 800)
  Use when: Build/test failures, errors
  Example: /quick-diagnose

/pre-commit-check
  Comprehensive quality checks before commit
  Token savings: 95% reduction vs CI failures
  Use when: Before every commit
  Example: /pre-commit-check

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🛠️ SETUP & CONFIGURATION (2 commands)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

/configure-tool
  Save tool path to project CLAUDE.md
  Token savings: Eliminates repeated path questions
  Use when: Claude forgets tool paths
  Example: /configure-tool python C:\Python311\python.exe

/project-init
  Interactive project setup wizard
  Token savings: One-time comprehensive setup
  Use when: New project initialization
  Example: /project-init

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📈 OPTIMIZATION (2 commands)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

/optimize
  Analyze conversation for token efficiency
  Token savings: Identifies optimization opportunities
  Use when: Conversation feels expensive
  Example: /optimize

/estimate-cost
  Show token usage and cost for session
  Token savings: Helps decide when to /clear
  Use when: Monitoring spending
  Example: /estimate-cost

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🔄 DEVELOPMENT WORKFLOW (3 commands)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

/review-quick
  Fast code review for critical issues
  Token savings: Focused vs comprehensive review
  Use when: Before commit, quick validation
  Example: /review-quick src/auth.ts

/commit-semantic
  Generate semantic commit messages
  Token savings: Instant vs manual writing
  Use when: Ready to commit
  Example: /commit-semantic

/setup-optimization
  Install/update optimization framework
  Token savings: Framework installation
  Use when: First-time setup, updates
  Example: /setup-optimization

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🔧 FRAMEWORK UTILITIES (1 command)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

/discover-commands
  Browse all available commands (this command!)
  Token savings: Quick reference vs docs
  Use when: Finding the right command
  Example: /discover-commands

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

## Filtering Options

**Filter by category:**
```
/discover-commands category:context
/discover-commands category:quality
/discover-commands category:workflow
```

**Filter by savings potential:**
```
/discover-commands savings:high    # 80%+ reduction
/discover-commands savings:medium  # 50-79% reduction
/discover-commands savings:low     # <50% reduction
```

**Search by keyword:**
```
/discover-commands search:test
/discover-commands search:project
/discover-commands search:error
```

## Output Formats

**Quick View (default):**
- Command name, brief description, token savings
- One line per command
- Scannable at a glance

**Detailed View:**
```
/discover-commands --detailed

Includes:
- Full descriptions
- Use cases
- Examples
- Related commands
- Token savings methodology
```

**Category View:**
```
/discover-commands --by-category

Groups commands by category
Shows category descriptions
Highlights category benefits
```

## Usage Examples

### Example 1: New User Exploring

```
User: /discover-commands

Claude: [Shows all 17 commands organized by category]

User: Tell me more about /plan-work

Claude: [Explains /plan-work in detail with examples]
```

### Example 2: Finding Error Help

```
User: /discover-commands search:error

Results:
  /quick-diagnose - Fast error diagnosis
  /pre-commit-check - Catch errors before commit
```

### Example 3: Context Management

```
User: /discover-commands category:context

Results:
  📊 CONTEXT MANAGEMENT (3 commands)
  - /context-status
  - /save-checkpoint
  - /clear-smart
```

## Smart Recommendations

Based on current context, suggests relevant commands:

```
💡 Recommended for You:

Context is at 75% → Try: /context-status
Haven't committed in a while → Try: /pre-commit-check
Working on new project → Try: /analyze-project
```

## Integration

**After installation:**
- Run `/discover-commands` to see what's available
- Bookmark frequently used commands
- Share with team members

**Workflow:**
```
1. /discover-commands           # Browse available commands
2. /discover-commands search:X  # Find specific command
3. /command-name                # Run the command
```

## Benefits

✅ **No more guessing** - See all available commands
✅ **Find the right tool** - Search and filter
✅ **Learn as you go** - Descriptions include use cases
✅ **Stay updated** - New commands appear automatically
✅ **Quick reference** - Faster than reading docs

## Related Commands

- `/optimize` - After discovering commands, optimize usage
- `/estimate-cost` - See if commands are saving tokens
- `/setup-optimization` - Install new commands

## Notes

- Command list auto-updates as new commands are added
- Filtering is case-insensitive
- Can combine filters: `category:quality savings:high`
- Use `--help` with any command for detailed documentation
- This command itself uses minimal tokens (~500-800)
