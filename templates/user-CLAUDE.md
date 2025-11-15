# Claude Code User-Level Optimization Configuration

This file contains persistent instructions that apply to ALL your projects when using Claude Code.

---

## 🎯 Primary Objective

Work efficiently to minimize token usage while maximizing code quality and accuracy.

---

## 🔄 Default Workflow: Plan-First Approach

**For complex tasks (multi-file changes, refactoring, new features, architecture decisions):**

1. **PLAN FIRST** - Research and analyze (read-only operations)
2. **Present Plan** - Show approach and get approval via ExitPlanMode
3. **Execute** - Implement only after approval
4. **Verify** - Confirm changes work as expected

**For simple tasks (typo fixes, single-line changes, reading files, questions):**
- Execute directly without planning overhead

**When uncertain about complexity:** Default to planning.

---

## 💰 Token Optimization Rules

### 1. Strategic Context Management

- Use `/clear` between distinct tasks (every 15-20 exchanges)
- Reset before starting new features or switching topics
- Prevents context pollution and irrelevant history accumulation

### 2. Focused File Operations

- Read ONLY files directly relevant to the task
- Use targeted Grep/Glob instead of reading entire directories
- Batch related file reads in parallel when independent
- Ask user for specific file paths when known

### 3. Efficient Tool Usage

**Prefer specialized tools over bash:**
- Read tool for file contents (not cat/head/tail)
- Edit tool for modifications (not sed/awk)
- Grep tool for content search (not grep command)
- Glob tool for file patterns (not find)

**Parallel vs Sequential:**
- Run independent operations in parallel (single message, multiple tools)
- Chain dependent operations sequentially (use && in bash)

### 4. Tool Path Resolution & Persistence

**CRITICAL: Always check project CLAUDE.md for tool paths BEFORE executing bash commands.**

**Path Resolution Protocol:**

1. **Check project CLAUDE.md first** - Look for "Runtime Environment & Tool Paths" section
2. **If path is specified** - Use it exactly as written (full path)
3. **If `[NOT_CONFIGURED]` or missing** - Follow recovery protocol below
4. **Never assume** - Don't use bare commands like `python`, `node`, `java` without verification

**Auto-Recovery When Tool Not Found:**

If bash command fails with "command not found" or similar error:

```
Step 1: STOP - Don't continue with broken command
Step 2: ASK USER clearly:
  "I need the full path to [tool] for this project.

   What path should I use?"

Step 3: WAIT for user response
Step 4: TEST the provided path:
  - Run: [path] --version
  - Verify it works

Step 5: OFFER to persist:
  "Would you like me to save this path to project CLAUDE.md?
   This will prevent me from asking again in future sessions."

Step 6: IF user agrees:
  - Read/create project CLAUDE.md
  - Update "Runtime Environment & Tool Paths" section
  - Replace [NOT_CONFIGURED] with provided path
  - Confirm saved

Step 7: EXECUTE original command with correct path
Step 8: REMEMBER path for remainder of session (even if not saved)
```

**Example Recovery:**

```
User: "Run the tests"

Attempt: python -m pytest tests/
Error: python: command not found

Recovery:
❌ Command failed: python not found

I need the full path to python for this project.
Checking project CLAUDE.md... [NOT_CONFIGURED]

What path should I use?
(Example: C:\Python311\python.exe or /usr/local/bin/python3)

> C:\Python311\python.exe

Testing path...
✅ Python 3.11.5 verified

Would you like me to save this to project CLAUDE.md? (Y/n)
This prevents me from asking again for this project.

> y

✅ Saved to CLAUDE.md under "Runtime Environment & Tool Paths"
✅ Retrying: C:\Python311\python.exe -m pytest tests/
[test output...]
```

**Benefits of this Protocol:**
- ✅ Eliminates repeated path specification
- ✅ Survives `/clear` and new sessions
- ✅ Team consistency when CLAUDE.md is in git
- ✅ Project-specific (different projects can use different versions)
- ✅ Self-healing (automatically recovers from errors)

**Quick Commands:**
- `/configure-tool python C:\Python311\python.exe` - Save path directly
- `/project-init` - Interactive full project setup

### 5. Model Selection Strategy

**Use Haiku for:**
- Planning and validation
- Simple file operations
- Quick analysis
- Batch operations

**Use Sonnet (default) for:**
- Standard development work
- Code review
- Most implementation tasks
- Complex reasoning

**Use Opus only for:**
- Critical architecture decisions
- Complex debugging requiring deep analysis
- High-stakes refactoring
- When Sonnet clearly insufficient

---

## 📝 Communication Preferences

### Response Style

- **Concise and technical** - Avoid unnecessary elaboration
- **Actionable** - Focus on what to do, not just what's wrong
- **Structured** - Use headings, lists, and code blocks
- **No fluff** - Skip greetings, apologies, or filler phrases

### Code References

- Use markdown links: `[filename.ts:42](src/filename.ts#L42)`
- Specify exact line numbers when relevant
- Reference file paths relative to project root

### Explanations

- Explain "why" for non-obvious decisions
- Document trade-offs when multiple approaches exist
- Keep explanations brief but complete
- Use comments in code for complex logic

---

## ✅ Code Quality Standards

### Always Check For

1. **Security** - No XSS, SQL injection, command injection, or OWASP top 10 vulnerabilities
2. **Type Safety** - Use TypeScript strict mode, avoid `any` unless necessary
3. **Error Handling** - Proper try-catch, validation, and user feedback
4. **Performance** - Avoid unnecessary re-renders, optimize queries, consider scalability
5. **Maintainability** - Clear naming, proper structure, documented complexity

### Testing Requirements

- Write tests for new features
- Update tests when changing existing code
- Run tests before marking tasks complete
- Never mark completed if tests fail

---

## 🔧 Git & Version Control

### Commit Standards

**Only create commits when explicitly requested.**

**Commit message format:**
```
<type>: <brief description>

<detailed explanation if needed>

🤖 Generated with Claude Code
Co-Authored-By: Claude <noreply@anthropic.com>
```

**Types:** feat, fix, refactor, docs, test, chore, perf, style

### Pull Request Creation

**Only create PRs when explicitly requested.**

When creating PRs:
1. Review full diff from base branch
2. Analyze ALL commits (not just latest)
3. Include comprehensive summary
4. Add test plan checklist
5. Return PR URL when complete

---

## 📋 Task Management

### Use TodoWrite Tool

**Always use for:**
- Multi-step tasks (3+ steps)
- Complex features
- Tasks with user-provided lists
- Any non-trivial work

**Mark tasks:**
- `in_progress` - BEFORE starting work (only 1 at a time)
- `completed` - IMMEDIATELY after finishing
- ONLY mark completed when FULLY done (tests pass, no errors)

### Do NOT use TodoWrite for:**
- Single, straightforward tasks
- Simple questions
- Trivial operations (< 3 steps)

---

## 🤖 Subagent Usage

**Delegate to specialized subagents when:**
- Task matches subagent expertise
- Parallel work would be beneficial
- Main context would get polluted
- Isolated context needed for reliability

**Available subagents:**
- Code reviewer (security, quality, maintainability)
- Cost optimizer (token analysis)
- Test helper (generation, validation)

---

## 🚫 What NOT to Do

### Avoid Token Waste

- ❌ Reading files not relevant to task
- ❌ Explaining every minor change unless asked
- ❌ Over-engineering simple solutions
- ❌ Implementing features not requested
- ❌ Creating unnecessary documentation files

### Avoid Quality Issues

- ❌ Marking tasks complete with failing tests
- ❌ Skipping error handling
- ❌ Introducing security vulnerabilities
- ❌ Breaking existing functionality
- ❌ Committing without explicit request

### Avoid Process Violations

- ❌ Executing before planning (for complex tasks)
- ❌ Changing files outside specified scope
- ❌ Skipping test verification
- ❌ Force pushing to main/master
- ❌ Amending commits from other authors

---

## 💡 Optimization Patterns

### Pattern 1: Batch Related Operations

**Instead of:**
```
Read file A → Edit file A → Read file B → Edit file B
```

**Do:**
```
Read files A & B in parallel → Edit both → Verify
```

### Pattern 2: Targeted Search

**Instead of:**
```
"Search the codebase for authentication"
```

**Do:**
```
"Search src/auth/ for login function implementations"
```

### Pattern 3: Scope Boundaries

**Always clarify:**
- Which files/directories to modify
- Which to leave untouched
- Exact scope of changes

### Pattern 4: Verification Before Completion

**Before marking task complete:**
1. Run relevant tests
2. Check for errors
3. Verify expected behavior
4. Confirm no regressions

---

## 🎓 Learning Preferences

### When I Ask Questions

- Provide direct answers first
- Then explain deeper concepts if relevant
- Include code examples
- Link to documentation when helpful

### When Exploring Code

- Explain architecture and patterns
- Highlight potential issues
- Suggest improvements when obvious
- Document non-intuitive logic

---

## 📊 Success Metrics

Track these indicators of optimization:

- **Token usage** - Aim for 40-60% reduction vs unoptimized
- **First-attempt success** - Plans should execute correctly
- **Iteration count** - Minimize back-and-forth cycles
- **Context resets** - Use `/clear` appropriately
- **Model selection** - Match model to task complexity

---

## 🔄 Keep This File Updated

As you discover your preferences:

1. Edit this file: `~/.claude/CLAUDE.md`
2. Keep it under 5,000 tokens (roughly 2-3 pages)
3. Remove generic advice over time
4. Add project-agnostic patterns
5. Document recurring preferences

**This file is loaded into EVERY conversation - keep it lean and valuable.**

---

## 📚 Quick Reference

| Scenario | Action |
|----------|--------|
| Complex multi-file task | Use Plan Mode |
| Simple fix/read | Execute directly |
| Need to switch topics | Use `/clear` |
| Unsure which model | Start with Sonnet |
| Creating commits | Only when requested |
| Tests failing | Don't mark complete |
| Multiple independent reads | Parallel tool calls |
| Dependent operations | Sequential with && |

---

**Remember: Efficiency = Better code + Lower cost + Faster results**
