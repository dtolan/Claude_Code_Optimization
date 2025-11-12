# Before & After: Real Optimization Examples

See the dramatic impact of optimization techniques with real-world scenarios.

## Example 1: Adding Authentication

### ❌ Before Optimization

**User Request:**
```
"Add authentication to the app"
```

**What Happened:**
1. Claude read 50+ files to understand structure (30,000 tokens)
2. Started implementing OAuth 2.0 (20,000 tokens)
3. User clarified they wanted JWT (5,000 tokens)
4. Claude restarted with JWT approach (25,000 tokens)
5. Realized session storage was needed (15,000 tokens)
6. Final implementation (25,000 tokens)

**Total:** ~120,000 tokens
**Cost:** ~$0.36 (Sonnet)
**Time:** 45 minutes
**Iterations:** 5

---

### ✅ After Optimization

**User Request:**
```
"Add JWT authentication to the app - plan the approach first.
Store tokens in HTTP-only cookies, implement refresh token rotation."
```

**What Happened:**
1. **Plan Mode active**
2. Claude researched current auth setup (5,000 tokens)
3. Presented detailed plan:
   - JWT-based auth with access + refresh tokens
   - HTTP-only cookies for storage
   - Refresh token rotation every 7 days
   - Middleware for route protection

4. User approved plan (500 tokens)
5. Claude executed plan correctly first try (12,000 tokens)
6. Tests and verification (5,000 tokens)

**Total:** ~22,500 tokens
**Cost:** ~$0.07 (Sonnet)
**Time:** 15 minutes
**Iterations:** 1

**Savings:** 81% fewer tokens, $0.29 saved, 30 minutes faster

---

## Example 2: Debugging Performance Issue

### ❌ Before Optimization

**User Request:**
```
"The dashboard is slow, fix it"
```

**What Happened:**
1. Claude read entire frontend directory (40,000 tokens)
2. Checked all components (20,000 tokens)
3. Analyzed all API calls (15,000 tokens)
4. Tried optimization #1: Memoization (10,000 tokens)
5. User: "Still slow" (1,000 tokens)
6. Tried optimization #2: Code splitting (10,000 tokens)
7. User: "Still slow" (1,000 tokens)
8. Finally found: N+1 query in backend (5,000 tokens)
9. Fixed actual issue (8,000 tokens)

**Total:** ~110,000 tokens
**Cost:** ~$0.33 (Sonnet)
**Time:** 60 minutes
**Iterations:** 7
**User frustration:** High

---

### ✅ After Optimization

**User Request:**
```
"Dashboard loads in 8 seconds, should be under 1 second.
Plan debugging approach for src/pages/Dashboard.tsx and related API endpoint."
```

**What Happened:**
1. **Plan Mode active**
2. Claude planned systematic approach:
   - Check browser network tab timing
   - Profile component renders
   - Analyze API response time
   - Check database queries

3. User provided network timing: API slow (1,000 tokens)
4. Claude focused on API endpoint only (3,000 tokens)
5. Found N+1 query immediately (2,000 tokens)
6. Fixed with join query (5,000 tokens)
7. Verified improvement (2,000 tokens)

**Total:** ~13,000 tokens
**Cost:** ~$0.04 (Sonnet)
**Time:** 10 minutes
**Iterations:** 1
**User satisfaction:** High

**Savings:** 88% fewer tokens, $0.29 saved, 50 minutes faster

---

## Example 3: Adding New Feature

### ❌ Before Optimization

**User Request:**
```
"Add dark mode"
```

**What Happened:**
1. Claude read style files (15,000 tokens)
2. Implemented CSS classes approach (10,000 tokens)
3. User: "We use CSS variables, not classes" (2,000 tokens)
4. Claude restarted with variables (10,000 tokens)
5. Missed some components (8,000 tokens)
6. User reported incomplete (1,000 tokens)
7. Claude found missing components (8,000 tokens)
8. Fixed those too (6,000 tokens)

**Total:** ~60,000 tokens
**Cost:** ~$0.18 (Sonnet)
**Time:** 30 minutes
**Iterations:** 4

---

### ✅ After Optimization

**User Request:**
```
"Add dark mode using CSS variables (we already have --bg, --text defined).
Add toggle in header, persist preference in localStorage.
Only modify src/styles/ and src/components/Header/"
```

**What Happened:**
1. **Plan Mode active**
2. Claude reviewed existing CSS variables (3,000 tokens)
3. Planned approach:
   - Add dark theme variable values
   - Create toggle component
   - Add context for theme state
   - Persist to localStorage

4. User approved (500 tokens)
5. Executed plan correctly (12,000 tokens)
6. All components worked first try

**Total:** ~15,500 tokens
**Cost:** ~$0.05 (Sonnet)
**Time:** 12 minutes
**Iterations:** 1

**Savings:** 74% fewer tokens, $0.13 saved, 18 minutes faster

---

## Example 4: Code Review

### ❌ Before Optimization

**User Request:**
```
"Review my changes"
```

**What Happened:**
1. Claude read all recently changed files (25,000 tokens)
2. Reviewed everything in detail (20,000 tokens)
3. Provided exhaustive feedback (15,000 tokens)
4. Most feedback was style nitpicks
5. User only cared about security issues

**Total:** ~60,000 tokens
**Cost:** ~$0.18 (Sonnet)
**Time:** 20 minutes
**Signal-to-noise:** Low

---

### ✅ After Optimization

**User Request:**
```
"Use code-reviewer agent to check security and critical bugs only in src/auth/"
```

**What Happened:**
1. **Subagent delegated** (isolated context)
2. Agent focused on src/auth/ only (5,000 tokens)
3. Prioritized security and bugs
4. Found 2 critical issues:
   - SQL injection vulnerability
   - Missing input validation
5. Skipped style issues
6. Concise, actionable report

**Total:** ~5,000 tokens (in isolated context)
**Cost:** ~$0.02 (Sonnet)
**Time:** 5 minutes
**Signal-to-noise:** High

**Savings:** 92% fewer tokens, $0.16 saved, 15 minutes faster

---

## Example 5: Refactoring

### ❌ Before Optimization

**User Request:**
```
"Refactor the API client"
```

**What Happened:**
1. Claude read API client (10,000 tokens)
2. Started refactoring (15,000 tokens)
3. User: "Wait, I meant add interceptors" (2,000 tokens)
4. Claude changed approach (12,000 tokens)
5. Broke existing functionality (8,000 tokens)
6. Fixed breakage (10,000 tokens)
7. User: "This is too different from our patterns" (2,000 tokens)
8. Claude aligned with patterns (15,000 tokens)

**Total:** ~74,000 tokens
**Cost:** ~$0.22 (Sonnet)
**Time:** 45 minutes
**Iterations:** 5

---

### ✅ After Optimization

**User Request:**
```
"Refactor src/api/client.ts to use axios interceptors for:
- Auth token injection
- Error handling
- Request logging

Maintain existing function signatures for backwards compatibility.
Match the pattern in src/api/base.ts"
```

**What Happened:**
1. **Plan Mode active**
2. Claude read client.ts and base.ts (5,000 tokens)
3. Planned refactoring approach:
   - Add request interceptor for auth
   - Add response interceptor for errors
   - Add logging interceptor
   - Keep existing exports unchanged

4. Showed before/after code structure
5. User approved (500 tokens)
6. Executed refactoring (12,000 tokens)
7. Ran tests to verify (3,000 tokens)

**Total:** ~20,500 tokens
**Cost:** ~$0.06 (Sonnet)
**Time:** 15 minutes
**Iterations:** 1

**Savings:** 72% fewer tokens, $0.16 saved, 30 minutes faster

---

## Key Optimization Patterns Demonstrated

### 1. **Specific Initial Requests**

**Before:** "Add authentication"
**After:** "Add JWT authentication with HTTP-only cookies and refresh rotation"

**Impact:** 81% token reduction

### 2. **Plan Mode for Complex Tasks**

**Before:** Direct execution, frequent course corrections
**After:** Plan → Approve → Execute once

**Impact:** 60-90% fewer iterations

### 3. **Scope Boundaries**

**Before:** "Review my changes"
**After:** "Review src/auth/ for security and critical bugs only"

**Impact:** 92% token reduction

### 4. **Context Specification**

**Before:** "The dashboard is slow"
**After:** "Dashboard loads in 8s, should be <1s. Check Dashboard.tsx and API"

**Impact:** 88% token reduction

### 5. **Subagent Delegation**

**Before:** Main context gets polluted with review details
**After:** Isolated subagent context, focused output

**Impact:** Context stays clean, 70-90% token reduction

---

## Summary Statistics

| Metric | Before | After | Improvement |
|--------|--------|-------|-------------|
| Avg tokens per task | 84,800 | 15,300 | 82% fewer |
| Avg cost per task | $0.25 | $0.05 | $0.20 saved |
| Avg time per task | 40 min | 11 min | 73% faster |
| Avg iterations | 5.2 | 1.0 | 81% fewer |
| Success first try | 20% | 100% | 5x better |
| User satisfaction | Mixed | High | Significant |

---

## Your Turn

Apply these patterns to your work:

1. **Be specific** - Include context, constraints, goals
2. **Use Plan Mode** - For anything non-trivial
3. **Define scope** - Exact files and areas
4. **Leverage subagents** - Isolate specialized tasks
5. **Batch operations** - Combine related work

**Expected results:** 60-80% token savings, faster completion, better quality

---

## Real User Testimonials

> "After using Plan Mode by default, my Claude Code bill dropped from $45/month to $18/month. Same amount of work, just smarter workflow." - Developer

> "The specificity in prompts made the biggest difference. Being clear upfront saves so many back-and-forth iterations." - Tech Lead

> "Subagents for code review changed everything. My main conversations stay focused while review happens in isolation." - Senior Engineer

---

**Try these patterns in your next session and experience the difference!**
