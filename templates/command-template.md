---
description: [Brief one-line description for /help command listing]
model: [haiku|sonnet|opus]
version: 1.1.0
---

[One-sentence description of what this command does]

## Purpose

[Explain why this command exists and what problem it solves. Be specific about the value proposition.]

## When to Use

**Use this command for:**
- [Specific use case 1]
- [Specific use case 2]
- [Specific use case 3]

**Don't use for:**
- [When NOT to use this command]
- [Alternative commands for other scenarios]

## Process

### 1. [Step Name]

```
[Show example output or interaction]

[Description of what happens in this step]
```

### 2. [Next Step Name]

```
[Example output]
```

### 3. [Final Step Name]

```
[Example completion output]
```

## Parameters

**Required:**
- `$ARGUMENTS` or `$1` - [Description of required parameter]

**Optional:**
- `--flag` - [Description of optional flag]
- `--option VALUE` - [Description of optional parameter]

## Output Modes

**Default mode:**
```
[Example of default output]
```

**Verbose mode** (`--verbose`):
```
[Example of detailed output]
```

**Quick mode** (`--quick`):
```
[Example of minimal output]
```

## Examples

### Example 1: [Common Scenario]

```
User: /command-name arg1

Claude: [Expected behavior and output]
```

### Example 2: [Edge Case]

```
User: /command-name --special-flag

Claude: [Expected behavior and output]
```

### Example 3: [Advanced Usage]

```
User: /command-name arg1 arg2 --detailed

Claude: [Expected behavior and output]
```

## Error Handling

**If [error condition]:**
```
❌ [Error message]

[Helpful explanation and suggested fix]
```

**If [another error]:**
```
⚠️  [Warning message]

[Explanation and options]
```

## Token Savings

**Without this command:**
```
[Describe manual approach]
Estimated tokens: X,XXX
Time: X minutes
```

**With this command:**
```
[Describe automated approach]
Estimated tokens: XXX
Time: X seconds

Savings: XX% reduction
```

## Benefits

✅ **[Benefit 1]** - [Explanation]
✅ **[Benefit 2]** - [Explanation]
✅ **[Benefit 3]** - [Explanation]

## Integration

**Works well with:**
- `/related-command-1` - [How they work together]
- `/related-command-2` - [How they complement each other]

**Typical workflow:**
```
1. /first-command      # [What this does]
2. /this-command       # [What this does]
3. /next-command       # [What this does]
```

## Related Commands

- `/similar-command` - [How it differs]
- `/complementary-command` - [When to use each]
- `/alternative-command` - [Comparison]

## Notes

- [Important note 1]
- [Important note 2]
- [Gotcha or limitation]
- [Best practice tip]

---

## Command Template Checklist

Before submitting this command, ensure:

**Required Sections:**
- [ ] YAML frontmatter with description, model, version
- [ ] Clear purpose statement
- [ ] When to use (and when NOT to use)
- [ ] Process/workflow description
- [ ] At least 2-3 usage examples
- [ ] Token savings estimate (if applicable)
- [ ] Benefits list
- [ ] Related commands

**Quality Checks:**
- [ ] Description is under 100 characters
- [ ] Examples use realistic scenarios
- [ ] Error handling is documented
- [ ] Output format is consistent with other commands
- [ ] Token savings methodology is sound
- [ ] No typos or grammar errors

**Model Selection:**
- [ ] Haiku: Simple operations, quick responses, <500 token output
- [ ] Sonnet: Standard complexity, 500-2000 token output (default)
- [ ] Opus: Complex reasoning, critical decisions, >2000 tokens

**Testing:**
- [ ] Tested in Claude Code
- [ ] Works with specified parameters
- [ ] Error cases handled gracefully
- [ ] Output format renders correctly
- [ ] Token usage measured

**Documentation:**
- [ ] Added to commands/README.md
- [ ] Updated CHANGELOG.md if new version
- [ ] Cross-referenced with related commands
- [ ] Examples are copy-pasteable

---

## Model Selection Guidelines

**Choose Haiku when:**
- Command does simple analysis (<200 lines of processing)
- Output is structured/templated
- Speed is more important than depth
- Examples: `/context-status`, `/save-checkpoint`, `/clear-smart`

**Choose Sonnet when:**
- Command requires moderate reasoning
- Output is 500-2000 tokens
- Balance of speed and capability needed
- Examples: `/analyze-project`, `/plan-work`, `/decide-approach`
- **Default choice for most commands**

**Choose Opus when:**
- Command makes critical decisions
- Requires deep architectural understanding
- Output quality is paramount
- Very rare - only when Sonnet fails
- Examples: Complex refactoring decisions, security audits

---

## Token Savings Methodology

**How to calculate token savings:**

1. **Measure baseline** (without command):
   - Count messages in typical manual flow
   - Estimate tokens per message (~500-1000)
   - Account for back-and-forth iterations
   - Include context pollution from wrong paths

2. **Measure with command**:
   - Count tokens in command execution
   - Include follow-up questions
   - Account for reduced errors

3. **Calculate savings**:
   ```
   Savings % = (Baseline - WithCommand) / Baseline * 100
   ```

4. **Be conservative**:
   - Use lower-end estimates
   - Account for variations
   - Round down, not up

**Example:**
```
Baseline: Manual project analysis
- Read 50 files manually: 35,000 tokens
- Back-and-forth questions: 5,000 tokens
- Total: 40,000 tokens

With /analyze-project:
- Command execution: 5,500 tokens
- Follow-up: 500 tokens
- Total: 6,000 tokens

Savings: (40,000 - 6,000) / 40,000 = 85%
Report as: 84% reduction (conservative)
```

---

## Contribution Notes

**To add this command to the framework:**

1. **Create file**: `commands/your-command.md`
2. **Fill template**: Use this template
3. **Test thoroughly**: In real Claude Code
4. **Update docs**:
   - Add to `commands/README.md`
   - Update `CHANGELOG.md`
   - Update count in main `README.md`
5. **Submit PR**: With clear description

**Naming conventions:**
- Use kebab-case: `my-command`
- Be descriptive: `analyze-project` not `analyze`
- Use verbs: `configure-tool` not `tool-config`
- Keep short: 2-3 words max

**File organization:**
- All commands in `commands/` directory
- One command per file
- File name = command name + `.md`
- Example: `/analyze-project` → `commands/analyze-project.md`
