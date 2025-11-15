# Advanced Workflow Patterns

This guide covers advanced techniques for maximizing Claude Code efficiency through custom commands, subagents, MCP servers, and hooks.

---

## Table of Contents

1. [Custom Slash Commands](#custom-slash-commands)
2. [Subagent Patterns](#subagent-patterns)
3. [MCP Server Integration](#mcp-server-integration)
4. [Hooks for Automation](#hooks-for-automation)
5. [Workflow Combinations](#workflow-combinations)

---

## Custom Slash Commands

### Understanding Slash Commands

Slash commands are reusable prompts that you can invoke with `/command-name`.

**Benefits:**
- ✅ Standardize common workflows
- ✅ Save typing and ensure consistency
- ✅ Share with team via git
- ✅ Reduce token usage through concise prompts

### Command Structure

**Basic command** (`~/.claude/commands/mycommand.md`):
```markdown
---
description: What the command does (shows in /help)
model: sonnet
---

Your prompt here.
This is what Claude will receive when you type /mycommand
```

**With arguments** (`~/.claude/commands/test-file.md`):
```markdown
---
description: Run tests for a specific file
model: haiku
---

Run tests for $ARGUMENTS.

Process:
1. Identify the test file for $ARGUMENTS
2. Run the tests using the project's test runner
3. Report results
4. If failures, explain what's wrong
```

Usage: `/test-file src/auth/login.ts`

### Command Variables

| Variable | Description | Example |
|----------|-------------|---------|
| `$ARGUMENTS` | All arguments passed | `/cmd foo bar` → "foo bar" |
| `$1, $2, $3...` | Positional arguments | `/cmd foo bar` → $1="foo", $2="bar" |

### Pattern 1: Quick Checks

**Purpose:** Fast validation without verbose output

**Example:** `~/.claude/commands/syntax-check.md`
```markdown
---
description: Quick syntax check without detailed review
model: haiku
---

Quickly scan $ARGUMENTS for syntax errors only.

Output format:
- ✅ No syntax errors found
OR
- ❌ Syntax errors: [list with line numbers]

Do NOT provide detailed review or style feedback.
```

**When to use:**
- Before commits
- Quick validation
- CI/CD integration

**Token savings:** 70-80% vs full review

### Pattern 2: Contextual Commands

**Purpose:** Commands that adapt to current conversation

**Example:** `~/.claude/commands/continue-optimized.md`
```markdown
---
description: Continue previous task with optimization focus
model: sonnet
---

Continue the previous task, but:
1. Review what was done so far
2. Identify token optimization opportunities
3. Proceed with the most efficient approach

Don't re-read files already in context.
Batch any parallel operations.
```

**When to use:**
- Multi-step projects
- After interruptions
- Resuming after `/clear`

### Pattern 3: Template Generators

**Purpose:** Generate code from patterns

**Example:** `~/.claude/commands/component.md`
```markdown
---
description: Create a React component with TypeScript and tests
model: sonnet
---

Create a React component named $1.

Requirements:
1. TypeScript with proper typing
2. Functional component with hooks
3. Props interface
4. Basic styling (CSS module)
5. Unit tests with React Testing Library
6. Storybook story

Use project conventions from CLAUDE.md.
Place in src/components/$1/
```

Usage: `/component UserProfile`

**Creates:**
```
src/components/UserProfile/
  ├── UserProfile.tsx
  ├── UserProfile.module.css
  ├── UserProfile.test.tsx
  └── UserProfile.stories.tsx
```

### Pattern 4: Multi-Stage Workflows

**Purpose:** Complex tasks broken into stages

**Example:** `~/.claude/commands/feature-complete.md`
```markdown
---
description: Complete feature with tests, docs, and review
model: sonnet
---

Implement feature: $ARGUMENTS

Workflow:
1. PLAN: Research and create implementation plan
2. IMPLEMENT: Write the code
3. TEST: Add comprehensive tests
4. DOCUMENT: Update relevant docs
5. REVIEW: Self-review for issues
6. CHECKLIST: Provide completion checklist

After each stage, summarize and await approval for next stage.
```

**Benefits:**
- Checkpoints for user feedback
- Prevents over-implementation
- Ensures completeness

### Command Best Practices

**DO:**
- ✅ Keep commands focused (one purpose)
- ✅ Use descriptive names
- ✅ Add clear descriptions
- ✅ Specify appropriate model
- ✅ Include expected output format
- ✅ Version control project-specific commands

**DON'T:**
- ❌ Make commands too generic
- ❌ Duplicate built-in functionality
- ❌ Skip error handling instructions
- ❌ Forget to document usage examples

---

## Subagent Patterns

### What Are Subagents?

Subagents are isolated AI instances that:
- Run in separate contexts (don't pollute main conversation)
- Have specialized tool access
- Return results to main conversation
- Can run in parallel

### When to Use Subagents

**✅ Use subagents for:**
- Isolated research (exploration without context pollution)
- Parallel tasks (multiple independent operations)
- Specialized analysis (code review, security audit)
- Large operations (don't bloat main context)

**❌ Don't use subagents for:**
- Simple, quick tasks
- When you need results in main conversation
- Following up on previous discussion

### Pattern 1: Code Review Agent

**File:** `~/.claude/agents/security-audit.md`
```markdown
---
description: Deep security audit with OWASP focus
tools: [Read, Grep, Glob]
model: sonnet
---

You are a security auditor. Analyze $ARGUMENTS for vulnerabilities.

Focus areas:
1. OWASP Top 10 vulnerabilities
2. Authentication/authorization flaws
3. Input validation issues
4. Secrets exposure
5. Dependency vulnerabilities

Output format:
## Critical Issues (Fix Immediately)
- [Issue with file:line, explanation, fix]

## High Priority
- [...]

## Recommendations
- [...]

Be thorough but concise.
```

**Usage pattern:**
```javascript
// In main conversation
You: "Launch security-audit agent for src/auth/"

Claude: [Launches agent]
[Agent performs deep analysis]

Agent returns: "Found 2 critical issues, 3 high priority..."

You: "Fix the critical issues"
Claude: [Fixes in main conversation context]
```

**Token efficiency:**
- Agent context isolated (doesn't pollute main)
- Main conversation stays focused
- Can re-run agent without rebuilding context

### Pattern 2: Exploration Agent

**File:** `~/.claude/agents/explore-architecture.md`
```markdown
---
description: Explore codebase architecture and patterns
tools: [Read, Grep, Glob, Bash]
model: haiku
---

Explore $ARGUMENTS and provide architectural overview.

Analyze:
1. Directory structure
2. Key patterns (MVC, layered, etc.)
3. Dependencies and their purposes
4. Entry points
5. Data flow

Output: Concise architectural summary with key insights.
Don't return full file contents, just findings.
```

**When to use:**
- New codebase onboarding
- Before refactoring
- Architecture decisions

**Benefit:** Learn codebase without polluting main conversation with massive file reads

### Pattern 3: Parallel Testing Agent

**File:** `~/.claude/agents/test-runner.md`
```markdown
---
description: Run tests and analyze failures
tools: [Bash, Read]
model: haiku
---

Run tests for $ARGUMENTS and analyze results.

Process:
1. Identify test command from package.json or conventions
2. Run tests
3. If failures, read failed test files
4. Provide concise failure summary

Return only: Pass/fail status and failure analysis.
Don't return full test output.
```

**Parallel pattern:**
```javascript
// Launch multiple agents in parallel
You: "Launch test-runner for backend and frontend in parallel"

Claude: [Launches 2 agents simultaneously]
Agent 1: "Backend: 23/25 tests passed, 2 failures in auth"
Agent 2: "Frontend: All 47 tests passed"

You: "Fix the backend auth failures"
```

### Pattern 4: Cost Optimization Agent

**File:** `~/.claude/agents/token-optimizer.md`
```markdown
---
description: Analyze conversation for token waste
tools: []
model: haiku
---

Analyze the main conversation for token inefficiencies.

Look for:
1. Repeated file reads
2. Broad searches (could be targeted)
3. Over-explanation
4. Sequential operations that could be parallel
5. Loaded but unused context

Output:
## Issues Found
[Prioritized list with token impact estimates]

## Recommendations
[Specific actions to optimize]

## Estimated Savings
[Token count estimates]
```

**Usage:** `/optimize` command could invoke this agent

### Subagent Best Practices

**DO:**
- ✅ Use for isolated research/analysis
- ✅ Launch parallel agents for independent tasks
- ✅ Keep agent responses concise
- ✅ Specify minimal tool access needed
- ✅ Use Haiku for agent tasks when possible

**DON'T:**
- ❌ Use for tasks requiring main context
- ❌ Return massive data to main conversation
- ❌ Launch agents for trivial tasks
- ❌ Forget to specify which tools agent needs

---

## MCP Server Integration

### What is MCP?

Model Context Protocol (MCP) allows Claude Code to connect to external services:
- Databases
- APIs
- Cloud services
- Custom tools

### Common MCP Patterns

#### Pattern 1: Database Explorer

**MCP Server:** Database connector (e.g., PostgreSQL)

**Command:** `~/.claude/commands/db-query.md`
```markdown
---
description: Query database and analyze results
model: sonnet
---

Execute SQL query: $ARGUMENTS

Process:
1. Connect via MCP database server
2. Execute query
3. Format results in readable table
4. Provide insights on the data

Safety: Only allow SELECT queries.
```

**Benefit:** Direct data access without manual exports

#### Pattern 2: API Integration

**MCP Server:** REST API connector

**Agent:** `~/.claude/agents/api-tester.md`
```markdown
---
description: Test API endpoints
tools: [MCP-HTTP]
model: sonnet
---

Test API endpoint $ARGUMENTS.

Process:
1. Make request via MCP
2. Verify response status
3. Validate response schema
4. Check for errors

Return: Pass/fail with details.
```

**Usage in CI/CD:**
```bash
# Automated API testing
claude-code run agent api-tester /api/users
```

#### Pattern 3: Cloud Resource Management

**MCP Server:** AWS/Azure/GCP connector

**Use cases:**
- Check deployment status
- Read logs from production
- Verify infrastructure state

**Security:** Use read-only MCP credentials

### MCP Best Practices

**DO:**
- ✅ Use read-only access when possible
- ✅ Validate MCP responses
- ✅ Document which MCP servers are required
- ✅ Handle connection failures gracefully

**DON'T:**
- ❌ Grant write access without careful consideration
- ❌ Expose sensitive credentials
- ❌ Use MCP for tasks that don't need external data

---

## Hooks for Automation

### What Are Hooks?

Hooks are shell commands that run automatically on events:
- Before/after tool calls
- On user message submit
- On specific file changes

### Hook Patterns

#### Pattern 1: Auto-Formatting

**Config:** `~/.claude/settings.json`
```json
{
  "hooks": {
    "afterEdit": "prettier --write {file}"
  }
}
```

**Benefit:** Code stays formatted without manual intervention

#### Pattern 2: Auto-Testing

**Config:** Project `.claude/settings.json`
```json
{
  "hooks": {
    "afterEdit": "npm test -- --findRelatedTests {file}"
  }
}
```

**Benefit:** Catch regressions immediately

#### Pattern 3: Commit Validation

**Config:**
```json
{
  "hooks": {
    "beforeCommit": "./scripts/pre-commit-check.sh"
  }
}
```

**Script checks:**
- Tests pass
- Linting clean
- No console.logs
- Types valid

#### Pattern 4: Token Budget Enforcement

**Config:**
```json
{
  "hooks": {
    "onPromptSubmit": "claude-token-check {tokens}"
  }
}
```

**Script:** Warn if over token budget for session

### Hook Best Practices

**DO:**
- ✅ Keep hooks fast (< 2 seconds)
- ✅ Provide clear error messages
- ✅ Make hooks optional (environment-based)
- ✅ Log hook execution for debugging

**DON'T:**
- ❌ Run expensive operations in hooks
- ❌ Block user with mandatory hooks
- ❌ Forget to handle hook failures

---

## Workflow Combinations

### Combo 1: Full Feature Development

**Workflow:**
```
1. /feature-plan [name]           # Command: Create plan
2. Launch explore-architecture    # Subagent: Research codebase
3. Implement with Plan Mode       # Standard: Build feature
4. Launch test-runner            # Subagent: Run tests
5. Launch code-reviewer          # Subagent: Review code
6. /commit-semantic              # Command: Create commit
7. Hook: Auto-format + final tests
```

**Token efficiency:** Each stage uses appropriate tool/model

### Combo 2: Bug Investigation

**Workflow:**
```
1. Launch explore-architecture "search for [bug-related code]"
2. Review agent findings
3. /diagnose [file]              # Command: Analyze specific file
4. Fix in Plan Mode
5. Launch test-runner
6. /review-quick [fixed file]
```

### Combo 3: Refactoring Project

**Workflow:**
```
1. Launch token-optimizer         # Check current efficiency
2. /refactor-plan [scope]        # Command: Create refactor plan
3. Execute phase by phase
4. Hook: Auto-format after each change
5. Launch test-runner after each phase
6. /estimate-cost                # Track token usage
```

### Combo 4: Code Review Workflow

**Workflow:**
```
1. /review-quick [files]                    # Quick scan
2. If issues: Launch security-audit        # Deep dive
3. If major issues: Launch code-reviewer   # Full review
4. Review findings
5. Fix issues in Plan Mode
6. Re-run reviews
```

---

## Advanced Tips

### 1. Conditional Commands

Create commands that adapt based on context:

```markdown
---
description: Test with appropriate runner
---

Detect test framework in $ARGUMENTS and use correct runner:
- If .test.ts → npm test
- If .spec.py → pytest
- If _test.go → go test

Run tests and report results.
```

### 2. Chained Agents

Launch agents that launch other agents:

```markdown
---
description: Comprehensive analysis agent
---

Analyze $ARGUMENTS by launching:
1. security-audit agent
2. code-reviewer agent
3. test-runner agent

Synthesize findings into unified report.
```

### 3. Context-Aware Hooks

Hooks that check context before running:

```bash
#!/bin/bash
# Only run tests if test files exist
if [ -d "tests/" ]; then
  npm test
fi
```

### 4. Template Chains

Commands that invoke other commands:

```markdown
---
description: Full component stack
---

Create component $1:
1. Execute /component $1
2. Execute /test-file src/components/$1
3. Execute /storybook $1
4. Execute /review-quick src/components/$1
```

---

## Measuring Efficiency

### Track These Metrics

**Per command:**
- Average token usage
- Time to completion
- Success rate

**Per agent:**
- Context isolation effectiveness
- Reusability (how often launched)
- Token savings vs main conversation

**Per workflow:**
- Total tokens end-to-end
- Steps that could be parallelized
- Redundant operations

### Optimization Cycle

1. **Measure** - Use `/estimate-cost` regularly
2. **Identify** - Find token waste patterns
3. **Improve** - Create commands/agents for repeated tasks
4. **Validate** - Measure again
5. **Iterate** - Refine and share improvements

---

## Next Steps

**Beginner:**
- Start with existing commands
- Try launching one agent
- Set up basic formatting hook

**Intermediate:**
- Create 2-3 custom commands for your workflow
- Use agents for code reviews
- Combine commands in workflows

**Advanced:**
- Build command chains
- Set up MCP integrations
- Create comprehensive hooks
- Share your patterns with community

---

## Resources

- [Commands README](../commands/README.md) - Command reference
- [Agents README](../agents/README.md) - Agent reference
- [Examples](../examples/before-and-after.md) - Real-world patterns
- [FAQ](faq.md) - Common questions

---

**Have a great workflow pattern?** [Share it with the community!](https://github.com/dtolan/Claude_Code_Optimization/discussions)
