---
description: Fast code review focused on critical issues (security, bugs, performance)
model: sonnet
---

Perform a quick, focused code review of $ARGUMENTS (file path or recent changes if not specified).

## Review Focus Areas

### 🔒 Security (Priority: CRITICAL)
- Input validation and sanitization
- SQL injection vulnerabilities
- XSS vulnerabilities
- Authentication/authorization issues
- Secrets or credentials exposed
- Command injection risks
- Path traversal vulnerabilities

### 🐛 Bugs (Priority: HIGH)
- Logic errors
- Off-by-one errors
- Null/undefined handling
- Type mismatches
- Race conditions
- Memory leaks
- Infinite loops

### ⚡ Performance (Priority: MEDIUM)
- Unnecessary re-renders (React)
- N+1 query problems
- Inefficient algorithms
- Large data structures in loops
- Missing indexes
- Blocking operations

### 🧹 Code Quality (Priority: LOW)
- Obvious typos
- Unused variables
- Dead code
- Missing error handling
- Inconsistent naming

## Review Process

1. **Read the specified files** (or recent changes)
2. **Scan for critical issues first** (security, bugs)
3. **Note performance concerns**
4. **Skip minor style issues** (this is a quick review)

## Output Format

```
⚡ Quick Code Review: [filename]

🔴 CRITICAL Issues (Fix immediately):
- [Issue 1 with line number and explanation]
- [Issue 2 with line number and explanation]

🟠 HIGH Priority (Fix before merge):
- [Issue 1 with line number and explanation]

🟡 MEDIUM Priority (Consider addressing):
- [Issue 1 with line number and explanation]

✅ Looks Good:
- [Positive observations]

Overall: [PASS / NEEDS WORK / BLOCKING ISSUES]
```

## Rules

- **Be specific**: Include line numbers and code snippets
- **Be concise**: This is a quick review, not comprehensive
- **Prioritize correctly**: Security > Bugs > Performance > Style
- **Suggest fixes**: Don't just identify problems, suggest solutions
- **Skip minor issues**: Focus on what matters

## If No Issues Found

State clearly: "✅ No critical issues found in quick review."

Then optionally mention areas that could be improved if time permits.

## Scope

If no file specified, review the most recent code changes in the conversation.
