# What is Claude Code? - A Beginner's Guide

> **New to Claude Code?** This guide explains everything from scratch. No prior experience needed!

---

## The Basics

### What is Claude Code?

Claude Code is an **AI coding assistant** that works inside VS Code (Visual Studio Code). Think of it as having an expert programmer sitting next to you, helping with your code.

**Key features:**
- 💬 **Conversational** - Talk to it in plain English
- 🔧 **Hands-on** - It can read, write, and edit files for you
- 🧠 **Context-aware** - Understands your entire codebase
- 🎯 **Task-focused** - Completes multi-step tasks automatically

### How is this different from ChatGPT or other AI tools?

| Feature | Claude Code | ChatGPT/Copilot |
|---------|-------------|-----------------|
| **File Access** | ✅ Can read/write your files directly | ❌ Copy-paste only |
| **Multi-file Changes** | ✅ Edits multiple files in one go | ❌ One at a time |
| **Terminal Access** | ✅ Runs commands for you | ❌ Manual execution |
| **Context** | ✅ Sees your whole project | ⚠️ Limited context |
| **Task Completion** | ✅ Plans and executes | ⚠️ Suggestions only |

### What can Claude Code do?

**Common tasks:**
- 🐛 **Debug issues** - "Fix the login bug"
- ✨ **Add features** - "Add dark mode to the settings page"
- 🔄 **Refactor code** - "Extract this into a reusable component"
- 📝 **Write tests** - "Add tests for the authentication module"
- 🔍 **Explain code** - "How does this API integration work?"
- 🚀 **Setup projects** - "Initialize a React project with TypeScript"

---

## How Does It Work?

### The Conversation Model

You interact with Claude Code through **natural conversation**:

```
You: "The login button isn't working. Can you help debug it?"

Claude: "I'll investigate the login button issue. Let me:
1. Check the LoginForm component
2. Review event handlers
3. Check API calls
4. Look for console errors

[Claude reads relevant files and finds the issue]

Found the problem! The onClick handler has a typo...
[Claude fixes the issue]

Done! The login button should work now."
```

### Understanding Modes

Claude Code has two main modes:

#### **Auto Mode** (Traditional)
1. You ask Claude to do something
2. Claude does it immediately
3. You review the results

**Good for:** Simple, straightforward tasks

#### **Plan Mode** (Recommended)
1. You ask Claude to do something
2. Claude researches and creates a plan
3. Claude shows you the plan
4. You approve
5. Claude executes

**Good for:** Complex tasks, new features, when you're unsure

**💡 This framework defaults to Plan Mode** because it prevents expensive mistakes!

---

## Key Concepts

### Tokens - The Currency of AI

**What are tokens?**
- Roughly 4 characters = 1 token
- "Hello world" ≈ 3 tokens
- Both input (your messages) and output (Claude's responses) cost tokens

**Why do tokens matter?**
- You pay for tokens used
- More tokens = higher cost
- Efficient conversations save money

**Example costs (Sonnet model):**
- Input: $3 per million tokens ($0.003 per 1,000)
- Output: $15 per million tokens ($0.015 per 1,000)

**Typical conversation:**
- Without optimization: 100,000 tokens = $0.30
- With optimization: 40,000 tokens = $0.12
- **Savings: $0.18 per session**

### Context Window

**What is it?**
The "memory" Claude has during a conversation. Think of it as a workspace.

**Why it matters:**
- Limited size (typically 200,000 tokens for Sonnet)
- Once full, oldest information gets forgotten
- Loading unnecessary files wastes context

**Best practices:**
- Load only files you need
- Use `/clear` between distinct tasks
- Be specific about which files to look at

### Models - Different AI Sizes

Claude Code offers three models:

#### **Haiku** - The Speedster 🏃
- **Speed**: ⚡⚡⚡ Very fast
- **Cost**: $ Cheapest
- **Use for**: Simple tasks, quick checks, planning phases

#### **Sonnet** - The Workhorse 🐴
- **Speed**: ⚡⚡ Fast
- **Cost**: $$ Moderate
- **Use for**: Most development work (default)

#### **Opus** - The Genius 🧠
- **Speed**: ⚡ Slower
- **Cost**: $$$$$ Expensive
- **Use for**: Critical decisions, complex debugging

**💡 This framework automatically guides Claude to use the right model for each task.**

---

## Getting Started

### Step 1: Install VS Code

If you don't have VS Code yet:
1. Download from [code.visualstudio.com](https://code.visualstudio.com)
2. Install on your computer
3. Open VS Code

### Step 2: Install Claude Code Extension

1. Open VS Code
2. Click the Extensions icon (or press `Ctrl+Shift+X`)
3. Search for "Claude Code"
4. Click "Install"

### Step 3: Authenticate

1. Open Claude Code (usually sidebar)
2. Sign in with your Anthropic account
3. You're ready to go!

### Step 4: Install This Optimization Framework

This is where our framework comes in! It teaches Claude how to work efficiently:

```bash
# Clone and run setup
git clone https://github.com/dtolan/Claude_Code_Optimization
cd Claude_Code_Optimization
./setup.sh  # or .\setup.ps1 on Windows

# Restart VS Code
```

See [SETUP.md](../SETUP.md) for detailed instructions.

---

## Basic Usage

### Starting a Conversation

Click the Claude Code icon and type your request:

**❌ Less effective:**
```
"Fix the bug"
```

**✅ More effective:**
```
"The login button on the home page isn't submitting the form.
Can you help debug src/components/LoginForm.tsx?"
```

### Common Commands

While chatting with Claude, you can use these built-in commands:

- `/clear` - Start fresh conversation (use between tasks)
- `/help` - See available commands
- `/memory` - View loaded configuration files

**With this framework, you also get:**
- `/optimize` - Check token efficiency
- `/review-quick` - Fast code review
- `/estimate-cost` - See current usage

### File References

Tell Claude which files to look at:

```
"Look at src/utils/format.ts and explain how date formatting works"

"Update components/Header.tsx to add a search bar"

"Search for 'API_KEY' in the codebase"
```

### Approving Actions

When Claude wants to make changes, it will ask for approval:

```
Claude: "I'll update these 3 files:
1. src/auth/login.ts
2. src/components/LoginForm.tsx
3. tests/auth.test.ts

Proceed?"

You: "Yes" or "No, only update the LoginForm"
```

---

## Best Practices

### 1. Be Specific

**❌ Vague:**
```
"Make the app better"
```

**✅ Specific:**
```
"Add input validation to the email field in src/forms/ContactForm.tsx
Require valid email format and show error message"
```

### 2. Use Plan Mode for Complex Tasks

**When to use:**
- Multi-file changes
- New features
- Refactoring
- Architecture decisions

**Benefits:**
- Prevents wrong directions
- Saves tokens
- Gets buy-in before execution

### 3. Clear Between Tasks

After completing a distinct task, use `/clear`:

```
You: "Add the dark mode feature"
[Claude completes the work]
You: "/clear"
[Start new task with fresh context]
You: "Now help me optimize the database queries"
```

### 4. Load Only What You Need

**❌ Wasteful:**
```
"Look at the entire codebase and find where we handle authentication"
```

**✅ Efficient:**
```
"Search for 'authentication' in the src/auth/ directory"
```

### 5. Batch Related Requests

**❌ Inefficient:**
```
"Add a button"
[wait for response]
"Style it blue"
[wait for response]
"Add a click handler"
```

**✅ Efficient:**
```
"Add a blue button with a click handler that logs 'clicked' to console"
```

---

## Common Pitfalls

### ❌ Not Being Specific Enough
**Result:** Claude makes assumptions, wrong direction, wasted tokens

**Fix:** Provide file paths, specific requirements, examples

### ❌ Never Using `/clear`
**Result:** Context bloat, slower responses, hitting limits

**Fix:** Clear between distinct tasks (every 15-20 exchanges)

### ❌ Reading Entire Codebase
**Result:** Massive token usage, slow responses

**Fix:** Be specific about which files/directories to examine

### ❌ Skipping Plan Mode
**Result:** Wrong approach chosen, need to restart, token waste

**Fix:** Use Plan Mode for anything non-trivial

### ❌ Not Installing This Framework
**Result:** Missing 40-80% potential savings!

**Fix:** Install the optimization framework (you're reading it!)

---

## Learning Path

### Week 1: Basics
- ✅ Install Claude Code and this framework
- ✅ Try simple tasks (read files, explain code)
- ✅ Get comfortable with conversation flow
- ✅ Learn to use `/clear`

### Week 2: Intermediate
- ✅ Use Plan Mode for complex tasks
- ✅ Try multi-file changes
- ✅ Use `/optimize` and `/estimate-cost`
- ✅ Create your first custom command

### Week 3+: Advanced
- ✅ Customize CLAUDE.md for your needs
- ✅ Create project-specific templates
- ✅ Use subagents for isolated tasks
- ✅ Optimize your workflow patterns

---

## Getting Help

### When Things Go Wrong

1. **Check the FAQ** - [docs/faq.md](faq.md)
2. **Review troubleshooting** - [SETUP.md troubleshooting section](../SETUP.md#troubleshooting)
3. **Ask in discussions** - [GitHub Discussions](https://github.com/dtolan/Claude_Code_Optimization/discussions)
4. **Report bugs** - [GitHub Issues](https://github.com/dtolan/Claude_Code_Optimization/issues)

### Learning Resources

- 📖 [Full README](../README.md) - Complete framework guide
- 🎓 [Plan Mode Guide](plan-mode-guide.md) - Deep dive on planning
- 📋 [Quick Reference](quick-reference.md) - Cheat sheet
- 💡 [Examples](../examples/before-and-after.md) - Real scenarios

---

## Next Steps

Ready to get started?

1. **Install the framework** - [SETUP.md](../SETUP.md)
2. **Read the FAQ** - [docs/faq.md](faq.md)
3. **Try your first optimization** - Use `/optimize` in your next conversation
4. **Join the community** - Star the repo, share your success!

---

## Quick Wins Checklist

After reading this guide, you should be able to:

- [ ] Explain what Claude Code is in one sentence
- [ ] Understand the difference between Auto and Plan Mode
- [ ] Know what tokens are and why they matter
- [ ] Start a conversation with Claude Code
- [ ] Use `/clear` between tasks
- [ ] Be specific in your requests
- [ ] Install the optimization framework
- [ ] Use `/optimize` to check efficiency

**Got all checkmarks?** You're ready to optimize! 🚀

---

**Still confused?** That's normal! Claude Code takes a bit of practice. Start with simple tasks and build up. The optimization framework will guide you automatically.

**Questions?** Ask in [GitHub Discussions](https://github.com/dtolan/Claude_Code_Optimization/discussions) - we're here to help!
