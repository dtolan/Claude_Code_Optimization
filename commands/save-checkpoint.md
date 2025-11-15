---
description: Save conversation checkpoint for later resume
model: haiku
---

Save current conversation state with a named checkpoint for resuming work across sessions.

## Purpose

Create a detailed summary of current progress that can be referenced when resuming work, especially after `/clear` or in new sessions. Saves 5-10K tokens vs. re-explaining everything.

## Process

1. **Capture Current State**
   - Task being worked on
   - Progress made so far
   - Key decisions and rationale
   - Important context
   - Next steps planned

2. **Create Checkpoint**
   - Generate unique checkpoint ID
   - Timestamp current state
   - Tag with provided name (if given)
   - Save to easily referenceable format

3. **Provide Resume Instructions**
   - How to reference this checkpoint
   - What information was preserved
   - Suggested next actions

## Input Format

```
/save-checkpoint [optional-name]
/save-checkpoint feature-auth-complete
/save-checkpoint before-refactor
/save-checkpoint end-of-day
```

## Output Format

```
💾 Creating Checkpoint...

Analyzing current conversation...
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Checkpoint Summary:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
ID: checkpoint-20251114-153045
Name: [NAME or Auto-generated]
Created: 2025-11-14 15:30:45

Current Task:
  Implementing user authentication system

Progress:
  ✅ Created User model with password hashing
  ✅ Implemented JWT token generation
  ✅ Added login endpoint with validation
  🔄 Working on: Password reset functionality
  ⏸️  Not started: Email verification

Key Decisions:
  - Using bcrypt for password hashing (cost factor: 12)
  - JWT expiration: 24 hours
  - Refresh tokens stored in Redis
  - Email service: SendGrid integration

Files Modified:
  - src/models/User.ts
  - src/routes/auth.ts
  - src/middleware/authenticate.ts
  - tests/auth.test.ts

Important Context:
  - Python path: C:\Python311\python.exe
  - Database: PostgreSQL on localhost:5432
  - Test DB: myapp_test

Next Steps:
  1. Implement password reset token generation
  2. Create reset password endpoint
  3. Add email template for reset link
  4. Write integration tests
  5. Update API documentation

Tokens in Current Session: ~45,000
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✅ Checkpoint Saved!

To resume this work:
  "I'm resuming from checkpoint: feature-auth-complete"

OR

  "Continue implementing user authentication.
   We completed login/JWT, now working on password reset."

💡 Tip: Use /clear after saving checkpoint to start fresh
```

## What Gets Saved

**Automatically Captured:**
- Current task/feature being worked on
- Completed work (what's done)
- In-progress work (what's being worked on now)
- Pending work (what's planned next)
- Important decisions made and why
- Files that were modified
- Tool paths and configuration
- Test results and status
- Environment details

**For Multi-Session Work:**
```
Checkpoint created for multi-session work.

Progress preserved:
  Day 1: ✅ Database schema designed
  Day 2: ✅ API endpoints implemented
  Day 3: 🔄 Writing integration tests (60% complete)

Resume point:
  "15 tests passing, 10 more to write
   Focus on error handling scenarios next"

Configuration saved:
  - All tool paths
  - Environment variables
  - Project conventions
```

## Use Cases

### Before Risky Changes
```
/save-checkpoint before-major-refactor

[Shows current stable state]

Now safe to proceed with risky refactoring.
If something breaks, can reference this stable state.
```

### End of Day
```
/save-checkpoint end-of-day-2025-11-14

[Saves all progress]

Tomorrow: Reference this checkpoint to resume instantly
without re-explaining everything.

Saves 5-10K tokens vs. "Here's what we did yesterday..."
```

### Before Context Clear
```
[Context at 85% - need to clear]

/save-checkpoint before-clear-phase2-done

[Saves state]

/clear

"Resume from checkpoint: before-clear-phase2-done"

[Continue with fresh context but preserved knowledge]
```

### Task Handoff
```
/save-checkpoint handoff-to-teammate

[Creates comprehensive summary]

Share checkpoint with teammate:
  - What's done
  - What's in progress
  - What's next
  - All important context
```

## Resume Instructions

**To Resume From Checkpoint:**

```
You: "I'm resuming from checkpoint: [name]
     [paste the checkpoint summary if available]

     Continue with [next task]"

Claude: [Has full context, continues seamlessly]
```

**Token Savings:**
- Without checkpoint: Re-explain everything (5-10K tokens)
- With checkpoint: Reference summary (500-1K tokens)
- **Savings: 80-90%** of context reconstruction cost

## Integration with /clear

**Recommended Pattern:**

```
1. Finish major phase of work
2. /save-checkpoint phase-complete
3. /clear (fresh context)
4. "Resume from checkpoint: phase-complete"
5. Continue next phase with clean context
```

This pattern maximizes:
- Context efficiency (clean slate per phase)
- Continuity (preserved knowledge)
- Token savings (avoid context bloat)

## Checkpoint Storage

**Where Checkpoints Are Saved:**

Checkpoints are displayed in the conversation for you to:
- Copy to a file
- Save in project notes
- Reference directly in chat

**Recommended Storage:**
```
# In your project
.checkpoints/
  checkpoint-feature-auth.md
  checkpoint-before-refactor.md
  checkpoint-end-of-sprint.md
```

**Or use project notes/wiki**

## Advanced Usage

**Multiple Checkpoints:**
```
/save-checkpoint phase1-database
[work on phase 2]
/save-checkpoint phase2-api
[work on phase 3]
/save-checkpoint phase3-testing

Now can reference any phase for comparison or rollback
```

**Checkpoint Diff:**
```
Compare checkpoints:
  Phase 1: Just database schema
  Phase 2: Added 15 API endpoints
  Phase 3: 45 tests written

Shows clear progress over time
```

## Related Commands

- `/context-status` - Check if checkpoint needed
- `/clear-smart` - Clear with automatic summary (similar to checkpoint)
- `/project-init` - Save project configuration
- `/configure-tool` - Save tool paths

## Notes

- Checkpoints are **snapshots**, not live-synced
- Use descriptive names for easy reference
- Checkpoint before any `/clear` operation
- More detailed checkpoints = easier resume
- Consider checkpointing before complex/risky work
- Useful for async/multi-day projects
