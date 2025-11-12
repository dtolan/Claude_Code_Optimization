# Specialized Subagents

These are specialized AI assistants that work with isolated contexts to prevent main conversation pollution.

## What Are Subagents?

**Subagents are specialized Claude instances** with:
- **Isolated context** - Don't pollute main conversation
- **Specific expertise** - Focused on particular tasks
- **Custom tool access** - Only tools they need
- **Parallel execution** - Can work while you continue main thread

## Benefits

1. **Context isolation** - Code review doesn't add to your main context
2. **Specialization** - Each agent is expert in their domain
3. **Reliability** - Agent maintains focus on their role
4. **Cost efficiency** - Smaller, focused contexts use fewer tokens

## Installation

Copy these files to your `~/.claude/agents/` directory:

**Windows:**
```bash
# Create directory if it doesn't exist
mkdir $env:USERPROFILE\.claude\agents -ErrorAction SilentlyContinue

# Copy agents
cp agents\*.md $env:USERPROFILE\.claude\agents\
```

**Mac/Linux:**
```bash
# Create directory if it doesn't exist
mkdir -p ~/.claude/agents

# Copy agents
cp agents/*.md ~/.claude/agents/
```

## Available Agents

### 🔍 code-reviewer
**Expertise:** Security, code quality, and maintainability

**When to use:**
- Before committing code
- After refactoring
- When implementing security-sensitive features
- Regular code quality checks

**Tools:** Read, Grep, Glob, Bash (git)

**Example:**
```
"Use the code-reviewer agent to review my authentication changes"
```

---

### 💰 cost-optimizer
**Expertise:** Token usage analysis and optimization

**When to use:**
- Conversation feels expensive
- Want to improve efficiency
- Learning optimization patterns
- Analyzing tool usage

**Tools:** Read, Grep

**Example:**
```
"Use the cost-optimizer agent to analyze token usage in this conversation"
```

---

### 🧪 test-helper
**Expertise:** Test generation, validation, and coverage

**When to use:**
- Need tests for new features
- Validating test coverage
- Fixing failing tests
- Test refactoring

**Tools:** Read, Edit, Bash (test runners)

**Example:**
```
"Use the test-helper agent to generate tests for the user service"
```

---

## How Subagents Work

1. **You invoke them** (explicitly or Claude detects need)
2. **They receive isolated context** (only relevant information)
3. **They perform specialized task** (review, optimize, test)
4. **They return focused report** (not full context dump)
5. **Main conversation continues** (no context pollution)

## Invocation Patterns

### Explicit Invocation (Recommended)

Direct and clear:
```
"Use the code-reviewer agent to check security in src/auth/"
```

### Automatic Detection

Claude may automatically delegate when:
- Description includes "proactively" or "must be used"
- Task clearly matches agent expertise
- Isolation would benefit main context

## Configuration Format

Each agent is a markdown file with YAML frontmatter:

```markdown
---
name: agent-name
description: When and how to use this agent
tools: Tool1, Tool2, Tool3
model: sonnet
---

[Detailed system prompt with agent instructions]
```

## Creating Custom Agents

1. **Identify specific need** - What task needs specialization?
2. **Define scope** - What should agent focus on?
3. **Limit tools** - Only what's necessary
4. **Write clear prompt** - Detailed instructions
5. **Test and refine** - Iterate on effectiveness

**Example Custom Agent:**
```markdown
---
name: api-tester
description: Tests API endpoints for correctness and edge cases
tools: Bash, Read, Write
model: sonnet
---

You are an API testing specialist. Your role is to:

1. Analyze API endpoint specifications
2. Generate comprehensive test cases
3. Execute tests and report results
4. Identify edge cases and potential issues

Focus on:
- Request/response validation
- Error handling
- Status codes
- Authentication
- Rate limiting
- Data validation

Provide clear, actionable test reports.
```

## Best Practices

1. **Invoke explicitly** - Clear invocation prevents confusion
2. **Provide context** - Tell agent what files/areas to focus on
3. **Use for isolation** - Delegate when main context getting crowded
4. **Reuse agents** - Consistent quality across invocations
5. **Customize freely** - Adjust agents to your workflow

## Troubleshooting

**Agent not available?**

1. Check file location:
   ```bash
   ls ~/.claude/agents/              # Mac/Linux
   dir %USERPROFILE%\.claude\agents\ # Windows
   ```

2. Verify file extension is `.md`
3. Check YAML frontmatter is valid
4. Restart Claude Code

**Agent not working as expected?**

1. Review the system prompt in the agent file
2. Ensure tools list includes what agent needs
3. Provide clearer invocation instructions
4. Check if agent has access to necessary files

**How to disable an agent?**

1. Remove or rename the `.md` file
2. Or move to a `disabled/` subdirectory
3. Restart Claude Code

## Advanced Usage

### Chaining Agents

Use multiple agents in sequence:
```
1. "Use test-helper to generate tests for auth module"
2. (After tests created)
3. "Use code-reviewer to review the new tests"
```

### Parallel Agents

Invoke multiple agents simultaneously:
```
"Use code-reviewer for security and cost-optimizer for token analysis"
```

### Resumable Workflows

Continue agent work across sessions using agent IDs.

---

## Common Use Cases

| Task | Agent | Why |
|------|-------|-----|
| Pre-commit review | code-reviewer | Catch issues before merge |
| Token optimization | cost-optimizer | Learn efficiency patterns |
| Test coverage | test-helper | Ensure proper testing |
| Security audit | code-reviewer | Identify vulnerabilities |
| Refactoring validation | code-reviewer | Maintain quality |

---

## Model Selection

**Haiku** - Simple, repetitive agent tasks
**Sonnet** - Most agents (default)
**Opus** - Complex analysis requiring deep reasoning

Specify in agent frontmatter:
```yaml
model: haiku  # or sonnet or opus
```

---

**Need inspiration?** Check examples in the Claude Code documentation for more agent patterns.
