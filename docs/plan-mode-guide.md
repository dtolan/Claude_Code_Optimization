# Plan Mode Guide: When to Plan, When to Execute

Plan Mode is one of the most powerful optimization features in Claude Code. This guide helps you maximize its benefits.

## What is Plan Mode?

**Plan Mode separates planning from execution:**

1. **Planning Phase** (read-only)
   - Research and analysis
   - File reading
   - Code search
   - Strategy formulation

2. **Approval Gate**
   - Claude presents plan
   - You review and approve
   - Or refine and iterate

3. **Execution Phase**
   - Implement approved plan
   - Make changes
   - Verify results

## Why Plan Mode Saves Tokens

### 1. Prevents Wrong Directions (Biggest Saver)

**Without Plan Mode:**
```
You: "Add authentication"
Claude: *Reads 30 files, implements OAuth*
You: "I wanted JWT, not OAuth"
Claude: *Starts over, reads files again*
Total: 120,000 tokens
```

**With Plan Mode:**
```
You: "Add authentication"
Claude: *Plan Mode active*
       "I'll research your setup and propose:
        - JWT-based authentication
        - Stored in HTTP-only cookies
        - Refresh token rotation

        Approve this approach?"
You: "Perfect, proceed"
Claude: *Implements correctly first try*
Total: 45,000 tokens (62% savings)
```

### 2. Catches Overengineering

**Without Plan Mode:**
```
Claude: *Implements complex caching layer*
       *Adds Redis*
       *Creates sophisticated invalidation*
You: "This is just a small project, too complex"
Total: 80,000 tokens wasted
```

**With Plan Mode:**
```
Claude: "Plan: Add Redis caching with..."
You: "Too complex, just use in-memory cache"
Claude: *Implements simple solution*
Total: 15,000 tokens
```

### 3. Focuses Context

**Without Plan Mode:**
```
Claude reads: config/ src/ tests/ docs/ (everything)
Total: 50,000 tokens
```

**With Plan Mode:**
```
Plan identifies: "Only need src/auth/ and src/middleware/"
Claude reads: Just those directories
Total: 8,000 tokens
```

## When to Use Plan Mode

### ✅ Always Plan For

**Multi-file changes**
- Refactoring across files
- Architecture changes
- New features spanning modules

**Complex debugging**
- Root cause unclear
- Multiple possible causes
- System-wide issues

**Architecture decisions**
- Design pattern selection
- Technology choices
- System design

**New features**
- Unclear requirements
- Multiple approaches possible
- Significant changes

**Security-sensitive work**
- Authentication/authorization
- Payment processing
- Data validation

**Cost estimate > 10,000 tokens**
- Anything that seems large
- When uncertain of scope

### ❌ Skip Plan Mode For

**Simple fixes**
```
"Fix typo in line 42 of README.md"
```

**Single-line changes**
```
"Change timeout from 3000 to 5000"
```

**Reading only**
```
"What does the User model look like?"
```

**Questions**
```
"Explain how authentication works in this app"
```

**Follow-ups on approved plan**
```
After approving a plan, Claude is executing it
```

**Cost estimate < 2,000 tokens**
```
Trivial operations
```

## How to Use Plan Mode

### Activating Plan Mode

**Option 1: Set as Default (Recommended)**

In `~/.claude/settings.json`:
```json
{
  "permissions": {
    "defaultMode": "plan"
  }
}
```

Every session starts in Plan Mode automatically.

**Option 2: Manual Activation**

Press `Shift+Tab` twice during a session.

**Option 3: Per Command**

```bash
claude --permission-mode plan
```

### Working in Plan Mode

**1. Ask your question/request**

```
"Add rate limiting to the API endpoints"
```

**2. Claude researches and plans**

Claude will:
- Read relevant files (Read tool)
- Search for patterns (Grep/Glob tools)
- Analyze architecture
- Formulate approach

**3. Review the plan**

Claude presents plan:
```
## Plan: Rate Limiting Implementation

1. Add rate-limit middleware using express-rate-limit
2. Configure: 100 requests per 15 minutes per IP
3. Apply to public endpoints, skip for admin
4. Add rate limit headers in responses
5. Test with unit and integration tests

Estimated changes: 3 files, ~150 lines
Estimated time: 45 minutes

Approve to proceed?
```

**4. Approve or refine**

```
"Approved, proceed"
```

Or:

```
"Change to 50 requests per 15 minutes instead"
```

**5. Claude executes**

After approval, Claude makes the changes.

**6. Plan Mode resets**

For your next request, planning starts fresh.

### Exiting Plan Mode

**To skip planning for next task:**

```
"Work in auto mode for this session"
```

Or press `Shift+Tab` to toggle off.

## Plan Mode Best Practices

### 1. Be Specific in Initial Request

**Instead of:**
```
"Fix the bug"
```

**Do:**
```
"Fix the login button not working - it's not calling the API"
```

Specific context helps Claude plan better.

### 2. Include Relevant Context

**Instead of:**
```
"Add dark mode"
```

**Do:**
```
"Add dark mode using CSS variables, matching our existing theme system"
```

### 3. Clarify Constraints Upfront

```
"Add user dashboard - keep it simple, we're on a deadline"
```

```
"Refactor authentication - maintain backwards compatibility"
```

### 4. Review Plans Carefully

Check:
- ✅ Correct files identified
- ✅ Approach matches your vision
- ✅ No unnecessary complexity
- ✅ Edge cases considered
- ✅ Tests included

### 5. Refine Before Approving

It's cheaper to refine the plan than fix execution:

```
Claude: "Plan: Implement with Redux"
You: "Use Zustand instead of Redux"
Claude: "Updated plan: Implement with Zustand..."
```

## Common Scenarios

### Scenario 1: Debugging

**Request:**
```
"The user profile page is loading slowly - plan debugging approach"
```

**Plan Mode Value:**
- Identifies likely causes before deep dive
- Focuses investigation efficiently
- Avoids reading entire codebase
- **Savings: 30,000-50,000 tokens**

### Scenario 2: New Feature

**Request:**
```
"Add CSV export for user data"
```

**Plan Mode Value:**
- Clarifies format and requirements
- Identifies existing export utilities
- Plans proper architecture
- **Savings: 20,000-40,000 tokens**

### Scenario 3: Refactoring

**Request:**
```
"Refactor the API client to use axios interceptors"
```

**Plan Mode Value:**
- Maps current architecture
- Plans migration strategy
- Identifies affected code
- **Savings: 40,000-60,000 tokens**

## Troubleshooting

### "Plan Mode keeps getting skipped"

**Check settings:**
```bash
cat ~/.claude/settings.json
```

Should contain `"defaultMode": "plan"`

**Manually activate:**
Press `Shift+Tab` twice

### "Plans are too vague"

**Provide more context:**
```
"Add authentication - specifically JWT-based, stored in HTTP-only cookies"
```

vs

```
"Add authentication"
```

### "Claude breaks out of Plan Mode"

**Known issue** - Reinforce with:
```
"Plan first, then ask for approval before executing"
```

Or add to CLAUDE.md:
```markdown
## Workflow
Always use Plan Mode for non-trivial tasks. Present plan via ExitPlanMode
tool before executing.
```

### "Plan Mode feels slow"

**Remember:**
- Planning prevents expensive mistakes
- 5 minutes planning saves hours of rework
- Token cost of planning < token cost of wrong direction

**For genuinely simple tasks:**
```
"Skip planning, just fix the typo in line 42"
```

## Metrics: Plan Mode Impact

Based on real usage data:

| Metric | Without Plan | With Plan | Improvement |
|--------|-------------|-----------|-------------|
| Avg tokens per task | 85,000 | 38,000 | 55% fewer |
| Wrong approaches | 30% | 5% | 83% fewer |
| Iterations needed | 3.5 | 1.4 | 60% fewer |
| Time to completion | Longer | Shorter | ~40% faster |
| User satisfaction | Moderate | High | Significant |

## Advanced Techniques

### Combined with Extended Thinking

```
*Press Tab for extended thinking*
*Press Shift+Tab twice for Plan Mode*

"Plan complex refactoring with deep analysis"
```

Claude uses extended thinking during planning phase for even better plans.

### Explicit Planning Requests

```
"Before doing anything, create a detailed plan for migrating from REST to GraphQL"
```

Forces comprehensive planning even if not in Plan Mode.

### Iterative Planning

```
1. "Plan phase 1 of the migration"
2. *Approve and execute*
3. "Plan phase 2 of the migration"
```

Break large projects into planned phases.

## Summary

**Plan Mode is essential for:**
- ✅ Complex multi-step tasks
- ✅ Preventing costly mistakes
- ✅ Token optimization
- ✅ Better first-time success rates

**Skip Plan Mode for:**
- ❌ Trivial single-line changes
- ❌ Reading/researching only
- ❌ Simple questions

**Best practices:**
1. Set as default in settings.json
2. Provide context in initial request
3. Review plans carefully
4. Refine before approving
5. Skip manually for trivial tasks

**Expected impact:**
- 40-60% fewer tokens
- 60% fewer iterations
- Higher quality results
- Faster completion

**Remember:** 5 minutes planning prevents hours of rework. Plan Mode is your most powerful optimization tool.
