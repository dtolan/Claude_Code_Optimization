---
description: Context reset with summary preservation
model: haiku
---

Clear conversation context while preserving a summary of key decisions, progress, and important information for continuity.

## Purpose

Better than plain `/clear` - resets context but creates a summary of what was discussed and decided, preventing the need to re-explain everything.

## Difference from /clear

**Regular `/clear`:**
- Wipes all context
- Next message starts completely fresh
- Must re-explain project, progress, decisions
- Costs 5-10K tokens to rebuild context

**`/clear-smart`:**
- Creates summary BEFORE clearing
- Summary preserved for reference
- Resume with key info intact
- Costs ~500-1K tokens to resume
- **Saves 80-90% of context rebuild cost**

## Process

1. **Analyze Current Conversation**
   - Extract key decisions made
   - Summarize progress on tasks
   - Identify important context
   - Note file changes and modifications
   - Capture configuration (tool paths, env vars)

2. **Generate Summary**
   - Concise but complete
   - Actionable items preserved
   - Important rationale included
   - Next steps clearly stated

3. **Clear Context**
   - Execute /clear to reset conversation
   - Keep summary accessible

4. **Provide Resume Template**
   - Show how to reference summary
   - Suggest next actions

## Output Format

```
🔄 Smart Context Clear

Analyzing conversation...
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📋 SUMMARY (Preserve This)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Session Summary:
  Duration: ~XX exchanges
  Primary Task: [Task description]
  Status: [In Progress / Completed / Blocked]

Progress Made:
  ✅ Implemented user authentication with JWT
  ✅ Created password hashing with bcrypt
  ✅ Added login endpoint with validation
  ✅ Wrote 15 unit tests (all passing)
  🔄 Started password reset functionality (50% complete)

Key Decisions:
  - bcrypt cost factor: 12 (security vs performance balance)
  - JWT expiration: 24 hours (user convenience)
  - Refresh tokens in Redis (performance)
  - SendGrid for email (reliability)

Configuration:
  Python: C:\Python311\python.exe
  Database: PostgreSQL localhost:5432
  Test DB: myapp_test
  Node: C:\Program Files\nodejs\node.exe

Files Modified:
  - src/models/User.ts (created, 85 lines)
  - src/routes/auth.ts (created, 120 lines)
  - src/middleware/authenticate.ts (created, 45 lines)
  - tests/auth.test.ts (created, 15 tests)

Important Context:
  - Using Express.js framework
  - TypeScript strict mode enabled
  - Jest for testing
  - PostgreSQL with Prisma ORM

Next Steps:
  1. Complete password reset token generation
  2. Create /auth/reset-password endpoint
  3. Design email template for reset link
  4. Add integration tests for reset flow
  5. Update API documentation

Blockers/Issues:
  [None / or list any issues]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✅ Summary Generated

Context will now be cleared.

To resume with this context:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Copy the summary above, then after /clear:

"Resuming previous work. Summary:
[Paste summary]

Continue with: [next task]"
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Ready to clear context? (Y/n)
```

## When Cleared

```
[After user confirms]

🗑️ Context Cleared

Fresh context with 200,000 tokens available.

Remember to reference your summary when resuming work!

💡 Quick resume:
   "I'm continuing the auth implementation.
    Completed login/JWT, now working on password reset.
    See summary for details."
```

## Use Cases

### Mid-Feature Development

```
Scenario: Working on large feature, context getting full

/clear-smart

Result:
  - Summary captures all progress
  - Context cleared for fresh slate
  - Continue feature with summary reference
  - Saves ~40K tokens of context rebuild
```

### Topic Switch

```
Scenario: Worked on Feature A, now need to work on Feature B

/clear-smart

Result:
  - Feature A progress summarized
  - Clear context for Feature B
  - Can reference Feature A summary if needed later
```

### Before Complex Refactoring

```
Scenario: About to do major refactoring, want clean context

/clear-smart

Result:
  - Current stable state summarized
  - Fresh context for refactoring work
  - Can reference pre-refactor state if needed
```

### Context Cleanup

```
Scenario: Many back-and-forth exchanges, context polluted

/clear-smart

Result:
  - Extract signal from noise
  - Summary has only important stuff
  - Continue with clean, efficient context
```

## What Gets Preserved

**Always Preserved:**
- ✅ Completed work
- ✅ In-progress tasks with status
- ✅ Key decisions and rationale
- ✅ File modifications
- ✅ Tool configuration (paths)
- ✅ Important environment details
- ✅ Next planned steps

**Filtered Out:**
- ❌ Failed attempts (unless relevant)
- ❌ Exploratory discussions
- ❌ Back-and-forth clarifications
- ❌ Temporary experiments
- ❌ Redundant information

**Result: Signal without noise**

## Token Savings Example

**Without /clear-smart:**
```
[Context gets full, user does /clear]

User: "I was working on auth system with JWT..."
      "We implemented login with bcrypt..."
      "The token expiration is 24 hours..."
      "We're using PostgreSQL with Prisma..."
      "The Python path is C:\Python311..."
      [etc - 5,000+ tokens to rebuild context]

Total: ~8,000 tokens to resume work
```

**With /clear-smart:**
```
User: "Resuming auth work - see summary.
       Continue with password reset endpoint."

[Reference to 500-token summary]

Total: ~500 tokens to resume work
```

**Savings: 93% token reduction**

## Integration with Other Commands

**Workflow Pattern:**

```
1. Check context: /context-status
   → Shows: 80% full, recommend clear

2. Save checkpoint: /save-checkpoint phase1-done
   → Creates detailed checkpoint

3. Smart clear: /clear-smart
   → Generates summary

4. Resume fresh:
   "Resuming from checkpoint and summary.
    Continue with next phase..."

Result: Maximum efficiency + continuity
```

## Smart vs Regular Clear

| Feature | `/clear` | `/clear-smart` |
|---------|----------|----------------|
| Resets context | ✅ | ✅ |
| Creates summary | ❌ | ✅ |
| Preserves decisions | ❌ | ✅ |
| Saves tool config | ❌ | ✅ |
| Shows next steps | ❌ | ✅ |
| Resume cost | ~8K tokens | ~500 tokens |
| Continuity | Manual | Automatic |

## Advanced Usage

**Conditional Clear:**
```
Use /context-status first:
  - If <50%: Don't clear, continue
  - If 50-75%: Plan to clear after task
  - If >75%: Use /clear-smart now
```

**Scheduled Clears:**
```
Every 15-20 exchanges:
  → /clear-smart
  → Resume with summary
  → Prevents gradual context degradation
```

**Multi-Phase Projects:**
```
Phase 1: Design → /clear-smart
Phase 2: Implement → /clear-smart
Phase 3: Test → /clear-smart
Phase 4: Deploy → done

Each phase gets fresh context with previous phase summary
```

## Related Commands

- `/context-status` - Check if clear needed
- `/save-checkpoint` - More detailed checkpoint
- `/estimate-cost` - See token usage before clearing
- `/optimize` - Find what's using context

## Notes

- Summary quality depends on conversation content
- More structured work = better summaries
- Consider /save-checkpoint for very detailed state
- Use /clear-smart proactively, not reactively
- Combines well with Plan Mode workflow
- Team can share summaries for handoffs
