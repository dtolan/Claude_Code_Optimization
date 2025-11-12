# Claude Code - Minimal Optimization Configuration

Lightweight starter configuration for token optimization.

---

## Primary Goal

Work efficiently: minimize token usage, maximize code quality.

---

## Workflow

**For complex tasks:** Plan first, then execute after approval.

**For simple tasks:** Execute directly.

---

## Token Optimization

1. Use `/clear` between distinct tasks (every 15-20 exchanges)
2. Read only relevant files
3. Use targeted searches (not broad scans)
4. Batch independent operations in parallel

---

## Communication

- Concise and technical
- No fluff or filler
- Code references: `[filename:line](path)`

---

## Code Quality

- Check for security vulnerabilities
- Handle errors properly
- Write/update tests
- Only mark complete when tests pass

---

## Model Selection

- **Haiku:** Simple tasks, planning, quick validation
- **Sonnet:** Most development work (default)
- **Opus:** Critical decisions only

---

## Task Management

Use TodoWrite for:
- Multi-step tasks (3+ steps)
- Complex features
- User-provided task lists

Mark `in_progress` before starting (only 1 at a time).
Mark `completed` immediately after finishing.

---

## Git

Only commit/PR when explicitly requested.

---

**This is a minimal starter. Expand as you discover preferences.**
