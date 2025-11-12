# Claude Code Optimization - Quick Reference

One-page cheat sheet for maximum efficiency.

## 🎯 Core Principles

1. **Plan first** for complex tasks (save 40-60% tokens)
2. **Use `/clear`** every 15-20 exchanges
3. **Match model to task** (Haiku→Sonnet→Opus)
4. **Be specific** in prompts
5. **Batch operations** when independent

## ⚙️ Essential Commands

| Command | Purpose |
|---------|---------|
| `/clear` | Reset context between tasks |
| `/memory` | View loaded CLAUDE.md files |
| `/optimize` | Analyze token usage |
| `/cost` | Estimate session cost |
| `/context` | Show context window usage |
| `/usage` | Session statistics |

## 🔄 Plan Mode

**Activate:** `Shift+Tab` twice or set default in `~/.claude/settings.json`

**Use for:**
- Multi-file changes ✅
- New features ✅
- Refactoring ✅
- Complex debugging ✅

**Skip for:**
- Simple fixes ❌
- Reading files ❌
- Questions ❌

## 💰 Model Selection

| Task Type | Model | Cost | When |
|-----------|-------|------|------|
| Planning | Haiku | $ | Quick validation |
| Development | Sonnet | $$ | Most work |
| Critical | Opus | $$$$$ | High-stakes only |

**Specify model:** "Use Haiku to validate this..."

## 🎯 Efficient Prompting

**❌ Vague:**
```
"Fix the bug"
```

**✅ Specific:**
```
"Fix login button in src/auth/LoginForm.tsx:42 - not calling API"
```

**❌ Broad:**
```
"Search for authentication"
```

**✅ Targeted:**
```
"Search src/auth/ only for JWT token validation"
```

## 📁 File Structure

```
~/.claude/
├── CLAUDE.md          # User-level config (all projects)
├── settings.json      # Plan Mode default
├── commands/          # Custom slash commands
│   ├── optimize.md
│   ├── review-quick.md
│   └── commit-semantic.md
└── agents/            # Specialized subagents
    ├── code-reviewer.md
    ├── cost-optimizer.md
    └── test-helper.md
```

## 🚀 Quick Optimizations

### 1. Use /clear Between Tasks
**Saves:** 20,000-50,000 tokens per clear

### 2. Targeted File Reading
**Instead of:** "Look at the codebase"
**Do:** "Read src/auth/login.ts only"
**Saves:** 30,000-80,000 tokens

### 3. Parallel Tool Calls
**Instead of:** Sequential reads
**Do:** Single message, multiple Read tools
**Saves:** 2,000-5,000 tokens

### 4. Batch Related Changes
**Instead of:** Three separate conversations
**Do:** "Add validation, write tests, update docs"
**Saves:** 15,000-30,000 tokens

## 🔧 CLAUDE.md Tips

**Keep under 5,000 tokens**

**Include:**
- ✅ Tech stack
- ✅ Build/test commands
- ✅ Code conventions
- ✅ File structure

**Exclude:**
- ❌ Generic advice
- ❌ Obvious best practices
- ❌ Verbose explanations

## 🤖 Subagent Usage

| Agent | Use When |
|-------|----------|
| `code-reviewer` | Pre-commit review |
| `cost-optimizer` | Token analysis |
| `test-helper` | Test generation |

**Invoke:** "Use code-reviewer agent to check security"

## 📊 Token Costs (Per 1M)

| Model | Input | Output |
|-------|-------|--------|
| Haiku | $1 | $5 |
| Sonnet | $3 | $15 |
| Opus | $15 | $75 |

**Typical session:** 40,000-80,000 tokens = $0.12-$0.24

## ⚡ Quick Wins Checklist

- [ ] Install user-CLAUDE.md
- [ ] Enable Plan Mode default
- [ ] Use `/clear` between tasks
- [ ] Specify file paths in prompts
- [ ] Batch related operations
- [ ] Use Haiku for simple tasks
- [ ] Review plans before approval

## 🎓 Common Patterns

### Debugging
```
"The X is slow - plan debugging approach for src/components/X/"
```

### New Feature
```
"Add Y feature - plan implementation matching our Z pattern"
```

### Refactoring
```
"Refactor X to use Y - maintain backwards compatibility"
```

### Code Review
```
"Use code-reviewer agent to check security in src/auth/"
```

## 📏 Success Metrics

**Good optimization:**
- 40-60% token reduction vs baseline
- <3 iterations per task
- `/clear` every 15-20 turns
- Context < 70% full

**Red flags:**
- Same file read 3+ times
- 5+ iterations on simple task
- Context > 80% full
- No `/clear` in 25+ turns

## 🔗 Quick Links

- [Full Documentation](../README.md)
- [Plan Mode Guide](plan-mode-guide.md)
- [Examples](../examples/before-and-after.md)
- [Contributing](../CONTRIBUTING.md)

## 💡 Remember

**Efficiency = Better code + Lower cost + Faster results**

Plan first, execute once, save tokens.
