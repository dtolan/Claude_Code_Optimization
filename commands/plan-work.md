---
description: Interactive task breakdown and execution planning
model: haiku
---

Interactive task breakdown that creates execution plan with steps, dependencies, and estimates.

## Purpose

Transforms vague user requests into structured execution plans. Asks clarifying questions, identifies dependencies, estimates effort, and creates a clear roadmap before starting work.

## When to Use

**Use /plan-work for:**
- Multi-step tasks with unclear scope
- Features requiring multiple file changes
- Refactoring with potential side effects
- Tasks where approach isn't immediately obvious
- Work that might affect multiple systems

**Don't use for:**
- Single file edits
- Trivial changes
- Well-defined tasks with clear steps
- Emergency hotfixes

## Process

### 1. Understand Request

```
📋 Task Planning Session
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Initial Request:
  "[USER_REQUEST]"

Analyzing request...
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Understanding:
  ✅ Goal: [What user wants to achieve]
  ✅ Scope: [What will be changed]
  ❓ Unclear: [Questions to ask]
```

### 2. Ask Clarifying Questions

**If Ambiguous:**
```
I need to clarify a few things before planning:

1. User Interface:
   ❓ Should the password reset be:
      a) Email-based token
      b) Security questions
      c) SMS code
      d) Other

   > a

2. Token Expiration:
   ❓ How long should reset tokens be valid?
      Suggestion: 1 hour for security

   > 1 hour sounds good

3. Email Service:
   ❓ Are you using an email service?
      Detected: No SMTP config found

      Options:
      a) SendGrid (recommended)
      b) AWS SES
      c) Mailgun
      d) Local SMTP

   > a
```

**If Clear:**
```
✅ Request is clear. Proceeding with planning...
```

### 3. Identify Dependencies

```
🔍 Dependency Analysis
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Required Components:
  ✅ User model (exists: src/models/User.ts)
  ⚠️  Email service (needs setup)
  ❌ Token generation (doesn't exist)
  ❌ Password reset endpoint (doesn't exist)

External Dependencies:
  📦 Need to install: @sendgrid/mail
  🔑 Need env var: SENDGRID_API_KEY

Files to Create:
  - src/services/email.ts
  - src/utils/tokens.ts
  - src/routes/password-reset.ts

Files to Modify:
  - src/routes/auth.ts (add routes)
  - src/models/User.ts (add resetToken field)
  - tests/auth.test.ts (add tests)
```

### 4. Break Down into Steps

```
📝 Execution Plan
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Phase 1: Setup & Dependencies
  1.1 Install SendGrid SDK
      Command: npm install @sendgrid/mail
      Time: 1 min

  1.2 Add environment variables
      File: .env
      Add: SENDGRID_API_KEY, RESET_TOKEN_EXPIRY
      Time: 2 min

Phase 2: Token Generation
  2.1 Create token utility
      File: src/utils/tokens.ts
      Functions: generateToken(), hashToken()
      Time: 10 min

  2.2 Write token tests
      File: tests/tokens.test.ts
      Coverage: generateToken, hashToken, expiry
      Time: 8 min

Phase 3: Database Updates
  3.1 Update User model
      File: src/models/User.ts
      Add: resetToken, resetTokenExpiry fields
      Time: 5 min

  3.2 Create migration
      File: migrations/add-reset-token.ts
      Time: 5 min

  3.3 Run migration
      Command: npm run migrate
      Time: 1 min

Phase 4: Email Service
  4.1 Create email service
      File: src/services/email.ts
      Functions: sendResetEmail()
      Time: 15 min

  4.2 Create email template
      File: src/templates/reset-password.html
      Time: 10 min

  4.3 Test email service
      File: tests/email.test.ts
      Use: Sendgrid test mode
      Time: 10 min

Phase 5: API Endpoints
  5.1 Create /request-reset endpoint
      File: src/routes/password-reset.ts
      Validates email, generates token, sends email
      Time: 15 min

  5.2 Create /reset-password endpoint
      File: src/routes/password-reset.ts
      Validates token, updates password
      Time: 15 min

  5.3 Add routes to app
      File: src/routes/auth.ts
      Mount password-reset routes
      Time: 3 min

Phase 6: Testing
  6.1 Write integration tests
      File: tests/password-reset.test.ts
      Test: Full flow (request → email → reset)
      Time: 20 min

  6.2 Run all tests
      Command: npm test
      Fix any failures
      Time: 10 min

Phase 7: Documentation
  7.1 Update API docs
      File: docs/api.md
      Document new endpoints
      Time: 10 min

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Total Steps: 17
Estimated Time: ~2.5 hours
Complexity: Medium
Risk: Low (well-defined feature)
```

### 5. Identify Risks

```
⚠️  Potential Issues
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Email Delivery
   Risk: SendGrid API key might not work
   Mitigation: Test in Phase 4.3 before proceeding

2. Token Security
   Risk: Weak tokens could be guessed
   Mitigation: Use crypto.randomBytes(32)

3. Database Migration
   Risk: Migration might fail in production
   Mitigation: Test migration on staging first

4. Rate Limiting
   Risk: Users could spam reset requests
   Mitigation: Add rate limiting (5 requests/hour)

5. Token Expiry
   Risk: User clicks expired link
   Mitigation: Clear error message, allow new request
```

### 6. Show Execution Order

```
📊 Dependency Graph
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Phase 1 (Setup)
    ↓
Phase 2 (Token Utils) ← Must complete before Phase 5
    ↓
Phase 3 (DB Updates) ← Must complete before Phase 5
    ↓
Phase 4 (Email) ← Must complete before Phase 5
    ↓
Phase 5 (Endpoints) ← Depends on 2, 3, 4
    ↓
Phase 6 (Testing) ← Requires everything
    ↓
Phase 7 (Docs)

⚠️  Phases 2, 3, 4 can be done in parallel
```

### 7. Get User Approval

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

This plan will:
  - Create 6 new files
  - Modify 3 existing files
  - Add 1 npm package
  - Require 2 environment variables
  - Take approximately 2.5 hours

Proceed with this plan? (Y/n/adjust)

> Y

✅ Plan approved! Creating TodoWrite items...

[Creates todo items for each phase]

Ready to start Phase 1? (Y/n)

> Y

🚀 Starting execution...
```

## Output Modes

### Quick Plan (default)
```
Simple numbered list
Time estimates
Total effort

Use for: Straightforward tasks
```

### Detailed Plan
```
Phases with substeps
Dependencies clearly marked
Risks identified
Parallel work opportunities

Use for: Complex features
```

### Minimal Plan
```
Just the steps
No estimates
Quick approval

Use for: User knows exactly what they want
```

## Integration with TodoWrite

**Automatic Todo Creation:**

```
After plan approval, /plan-work automatically:

1. Creates todo items for each major phase
2. Marks Phase 1 as in_progress
3. Provides clear task descriptions
4. Includes time estimates

Example todo list created:
  ⏳ Setup & Dependencies (Phase 1)
  ⏸️  Token Generation (Phase 2)
  ⏸️  Database Updates (Phase 3)
  ⏸️  Email Service (Phase 4)
  ⏸️  API Endpoints (Phase 5)
  ⏸️  Testing (Phase 6)
  ⏸️  Documentation (Phase 7)

User can see progress as phases complete.
```

## Example Sessions

### Example 1: Feature Request

```
User: "Add dark mode to the app"

/plan-work

Claude:
  📋 Task Planning Session

  Initial Request: "Add dark mode to the app"

  Clarifying questions:

  1. ❓ Scope of dark mode?
     a) Just color scheme toggle
     b) Full theme system (colors, spacing, etc.)
     c) Per-component customization

     > a

  2. ❓ User preference storage?
     a) LocalStorage (persists per browser)
     b) User account setting (syncs across devices)
     c) System preference (follows OS setting)

     > c

  ✅ Plan created:

  Phase 1: Theme Infrastructure
    1.1 Create theme context
    1.2 Add theme provider
    1.3 Create CSS variables for light/dark

  Phase 2: System Preference Detection
    2.1 Add prefers-color-scheme media query
    2.2 Create useTheme hook

  Phase 3: Update Components
    3.1 Replace hardcoded colors with CSS vars
    3.2 Test all components in both themes

  Phase 4: Testing
    4.1 Visual regression tests
    4.2 Accessibility checks (contrast ratios)

  Total: 4 phases, ~3 hours

  Proceed? Y
```

### Example 2: Refactoring

```
User: "Refactor the authentication system"

/plan-work

Claude:
  📋 Task Planning Session

  ⚠️  This is a large refactoring. Questions:

  1. ❓ What's wrong with current auth?
     > Too tightly coupled, hard to test

  2. ❓ What should change?
     a) Extract auth logic to service
     b) Add dependency injection
     c) Improve error handling
     d) All of the above

     > d

  3. ❓ Breaking changes acceptable?
     > No - must maintain API compatibility

  🔍 Analyzing current auth system...

  Found:
    - src/middleware/authenticate.ts (150 lines)
    - src/routes/auth.ts (200 lines)
    - src/utils/jwt.ts (80 lines)
    - 25 files importing these

  ⚠️  Risk Assessment:
    - High: Breaking existing code
    - Medium: Tests might need updates
    - Low: Performance impact

  📝 Execution Plan:

  Phase 1: Create New Structure (no breaking changes)
    1.1 Create src/services/AuthService.ts
    1.2 Implement all auth logic in service
    1.3 Write comprehensive tests

  Phase 2: Gradual Migration
    2.1 Update authenticate.ts to use AuthService
    2.2 Update routes to use AuthService
    2.3 Run tests after each change

  Phase 3: Cleanup
    3.1 Remove duplicate code
    3.2 Update all imports
    3.3 Run full test suite

  Phase 4: Verification
    4.1 Integration tests
    4.2 Test all 25 files that depend on auth
    4.3 Verify no breaking changes

  ⚠️  Recommended: Do this in a separate branch

  Estimated: 4-5 hours
  Complexity: High

  Proceed? Y/n/adjust
```

## Advanced Features

### Plan Adjustment

```
If user says "adjust":

What would you like to change?
  1. Add/remove steps
  2. Change order
  3. Adjust time estimates
  4. Split into smaller tasks
  5. Other

> 4

How would you like to split it?
  a) By phase (one PR per phase)
  b) By feature area
  c) Into day-sized chunks

> a

✅ Updated plan to show PR boundaries...
```

### Plan Templates

For common tasks, offers templates:

```
Detected: Adding new API endpoint

Template available: "REST API Endpoint"
  - Model creation
  - Route setup
  - Validation
  - Tests
  - Documentation

Use template? (Y/n)

> Y

✅ Applied template. Customizing for your endpoint...
```

## Benefits

✅ **Clear Scope**: No surprise complexity mid-task
✅ **User Alignment**: Confirm approach before starting
✅ **Risk Mitigation**: Identify issues before coding
✅ **Better Estimates**: Realistic time expectations
✅ **Parallel Work**: Identify independent tasks
✅ **Complete Work**: Don't forget documentation/tests

## Token Savings

**Without /plan-work:**
```
Start coding → realize missing dependency → backtrack
Start coding → user says "that's not what I meant" → rewrite
Mid-task → discover blocking issue → halt work
Finish code → forget tests/docs → incomplete

Wasted: 5,000-15,000 tokens on wrong approach
```

**With /plan-work:**
```
5 minutes of planning: ~800 tokens
Clear plan agreed upon: Execute efficiently
No backtracking: Straight to completion

Savings: 85-95% reduction in wasted tokens
```

## Related Commands

- `/decide-approach` - Technical decision help
- `/analyze-project` - Understand codebase first
- `/estimate-cost` - Token cost estimation

## Notes

- Planning takes 5-10 minutes but saves hours
- User can skip steps they don't need
- Plans are saved for reference
- Can be used in Plan Mode or regular mode
- Automatically creates TodoWrite items
- Works with any language/framework
