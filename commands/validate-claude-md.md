---
description: Validate CLAUDE.md syntax and token count
model: haiku
version: 1.1.0
---

Validate your CLAUDE.md file for syntax errors, token count, and optimization opportunities.

## Purpose

Prevent broken CLAUDE.md files and ensure they stay under the recommended 5,000 token limit. Catch syntax errors, formatting issues, and provide optimization suggestions.

## Process

```
🔍 CLAUDE.md Validation
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Analyzing: ~/.claude/CLAUDE.md

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📊 TOKEN ANALYSIS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

File Size: 8,245 bytes
Estimated Tokens: ~2,061
Target: <5,000 tokens

Status: ✅ GOOD (41% of limit)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ SYNTAX VALIDATION
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✅ File exists and readable
✅ Valid markdown format
✅ No corrupted characters
✅ Consistent line endings
✅ Headers properly formatted
✅ Code blocks correctly closed
✅ Lists properly indented

No syntax errors found!

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
💡 OPTIMIZATION OPPORTUNITIES
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Potential Savings: ~200 tokens

1. Verbose Section (Line 45-67)
   Current: 450 tokens
   Could be: 250 tokens
   Suggestion: Condense example code blocks

2. Repetitive Guidance (Line 120-145)
   Current: 380 tokens
   Could be: 250 tokens
   Suggestion: Use bulleted list instead of paragraphs

3. Redundant Instructions (Line 200-210)
   Current: 180 tokens
   Could be: 50 tokens
   Suggestion: Already covered in line 50-60

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📋 STRUCTURE CHECK
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Detected Sections:
✅ Purpose/Overview
✅ Core Workflow Principles
✅ Tool Selection Guidelines
✅ Code Quality Standards
✅ Version Control
✅ Task Management
✅ Communication Style
✅ Context Management

Recommended Sections (Optional):
⚠️  Missing: Runtime Environment (for tool paths)
⚠️  Missing: Project-Specific Conventions
ℹ️  Note: These are optional for user-level CLAUDE.md

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

## Validation Checks

### 1. File Accessibility
- File exists
- Readable permissions
- Not empty
- No binary characters

### 2. Syntax Validation
- Valid markdown
- Headers properly formatted (#, ##, ###)
- Code blocks closed (```)
- Lists consistently formatted
- No unclosed brackets/parens
- Line endings consistent

### 3. Token Count Analysis
```
Calculation method:
- Characters ÷ 4 = rough token estimate
- More accurate: Use tokenizer if available
- Conservative estimate (rounds up)

Thresholds:
  <3,000 tokens → ✅ EXCELLENT
  3,000-4,000   → ✅ GOOD
  4,000-5,000   → ⚠️  ACCEPTABLE
  5,000-7,000   → ⚠️  HIGH (consider optimizing)
  >7,000        → ❌ TOO LARGE (definitely optimize)
```

### 4. Structure Validation
- Logical section organization
- No obvious duplicates
- Standard sections present
- Project-appropriate content

### 5. Optimization Detection
- Verbose sections
- Repetitive content
- Redundant instructions
- Excessive examples
- Overly detailed explanations

## Parameters

**Validate user CLAUDE.md (default):**
```
/validate-claude-md
```

**Validate project CLAUDE.md:**
```
/validate-claude-md ./CLAUDE.md
/validate-claude-md path/to/CLAUDE.md
```

**Quick check (just token count):**
```
/validate-claude-md --quick
```

**Detailed analysis:**
```
/validate-claude-md --detailed
```

## Output Modes

### Quick Mode
```
/validate-claude-md --quick

Token Count: 2,061 / 5,000 ✅
Syntax: Valid ✅
Status: GOOD
```

### Standard Mode (default)
- Token analysis
- Syntax validation
- Optimization suggestions
- Structure check

### Detailed Mode
```
/validate-claude-md --detailed

Includes standard checks plus:
- Line-by-line token breakdown
- Section-by-section analysis
- Specific optimization recommendations
- Comparison with framework templates
- Historical token usage (if available)
```

## Common Issues and Fixes

### Issue: Token Count Too High

```
❌ Token Count: 8,500 / 5,000 (170% of limit)
   Status: TOO LARGE

This will reduce context available for conversations.

Recommendations:
1. Remove verbose examples (save ~1,200 tokens)
2. Condense repeated guidance (save ~800 tokens)
3. Move project-specific info to project CLAUDE.md (save ~1,500 tokens)
4. Use bullet points instead of paragraphs (save ~1,000 tokens)

Total Potential Savings: ~4,500 tokens
New Estimated Count: 4,000 tokens ✅

Apply optimizations? (Y/n)
```

### Issue: Syntax Errors

```
❌ Syntax Errors Found: 3

Line 45: Unclosed code block
  ```python
  def example():
      ...
  # Missing closing ```

Line 120: Invalid header format
  ####Header (missing space after #)
  Should be: #### Header

Line 200: Unmatched bracket
  [Link text(broken

Fix these errors? (Y/n)
```

### Issue: Structural Problems

```
⚠️  Structure Issues: 2

1. Duplicate Section Detected
   "Tool Selection" appears at line 50 and line 200
   Consider merging or removing one

2. Unusual Organization
   "Context Management" appears before "Core Principles"
   Standard order: Purpose → Principles → Specific Topics

These won't break functionality but may reduce clarity.

Reorganize? (Y/n)
```

## Auto-Fix Capabilities

**Safe auto-fixes (applied automatically):**
- Fix line ending inconsistencies
- Remove trailing whitespace
- Standardize header formatting
- Close unclosed code blocks (if obvious)
- Fix common markdown syntax errors

**Requires approval:**
- Reduce token count by condensing
- Remove duplicate sections
- Reorganize structure
- Delete verbose examples

**Never auto-fixed:**
- Content changes (meaning)
- Section removal (may be intentional)
- Major restructuring

## Integration with Other Commands

**Workflow:**
```
1. Edit CLAUDE.md manually
2. /validate-claude-md           # Check for issues
3. Fix any errors
4. /validate-claude-md --quick   # Verify fixes
5. Restart Claude Code           # Load changes
6. /memory                       # Confirm loaded
```

**With /configure-tool:**
```
/configure-tool python C:\Python311\python.exe
→ Adds to CLAUDE.md

/validate-claude-md
→ Verifies syntax still valid
→ Checks token count after addition
```

**With /setup-project-context:**
```
/setup-project-context
→ Generates project CLAUDE.md

/validate-claude-md ./CLAUDE.md
→ Validates generated file
→ Suggests optimizations
```

## Examples

### Example 1: Validation Success

```
User: /validate-claude-md

Claude:
✅ Validation Complete

Token Count: 1,850 / 5,000 (37% of limit)
Syntax: No errors
Structure: Well-organized
Optimization: No issues found

Your CLAUDE.md is in great shape! ✅
```

### Example 2: High Token Count

```
User: /validate-claude-md

Claude:
⚠️  Token Count Warning

Current: 5,800 tokens (116% of limit)
Recommended: <5,000 tokens

Suggestions:
1. Move project-specific info to ./CLAUDE.md (-1,200 tokens)
2. Condense example code blocks (-600 tokens)
3. Remove redundant sections (-400 tokens)

Potential new count: 3,600 tokens ✅

Show detailed optimization plan? (Y/n)
```

### Example 3: Syntax Errors

```
User: /validate-claude-md

Claude:
❌ Syntax Errors: 2

Line 67: Unclosed code block
Line 145: Malformed list item

Fix automatically? (Y/n)

User: Y

Claude:
✅ Fixed 2 syntax errors
✅ File validated successfully
Token count: 2,100 / 5,000

Recommend: Restart Claude Code to load fixes
```

## Benefits

✅ **Prevent broken CLAUDE.md** - Catch errors before they cause issues
✅ **Stay under token limit** - Keep context available for work
✅ **Optimize automatically** - Suggestions to reduce size
✅ **Syntax checking** - Valid markdown and format
✅ **Structural guidance** - Organize logically

## Token Savings

**Without validation:**
```
Create CLAUDE.md → Use it → Discover it's broken
Or: File grows too large → Consumes context → Slower responses
Cost: Wasted time debugging + reduced context
```

**With validation:**
```
Edit CLAUDE.md → /validate-claude-md → Fix issues
Ensures: Working file + optimal size
Savings: Prevention of issues + context preservation
```

## Related Commands

- `/memory` - Check if CLAUDE.md is loaded correctly
- `/configure-tool` - Add tool paths (validates after)
- `/setup-project-context` - Generate project CLAUDE.md (auto-validates)
- `/optimize` - Overall conversation optimization

## Notes

- Validation is non-destructive (only suggests changes)
- Auto-fixes require confirmation
- Token count is an estimate (±10% accuracy)
- Recommended to validate after major edits
- Works with both user and project CLAUDE.md files
- Can be run anytime, doesn't affect current session
