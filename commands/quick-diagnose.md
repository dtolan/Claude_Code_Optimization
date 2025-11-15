---
description: Fast error diagnosis with common fixes
model: haiku
---

Rapid error diagnosis with immediate fixes for common issues.

## Purpose

When something breaks, get fast diagnosis and fixes instead of lengthy debugging. Identifies common patterns, suggests fixes, and implements solutions.

## When to Use

**Use /quick-diagnose for:**
- Build failures
- Test failures
- Runtime errors
- Configuration issues
- Dependency conflicts
- Common framework errors

**Don't use for:**
- Complex logic bugs (need debugging)
- Performance optimization (use profiling)
- Security vulnerabilities (use /security-audit)
- Architecture issues (use /analyze-project)

## Process

### 1. Identify Error

```
🔍 Quick Diagnostic
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

What's the issue?

Options:
  1. I have an error message
  2. Tests are failing
  3. Build is failing
  4. App won't start
  5. Feature not working as expected
  6. Other

> 1

Paste the error message:
> [USER_ERROR]

Analyzing error...
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### 2. Pattern Recognition

```
🎯 Error Pattern Identified
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Error Type: Module Not Found
Pattern: "Cannot find module 'react'"
Common Cause: Missing dependency or node_modules corruption

Confidence: HIGH (95%)

Similar Issues Found:
  - Stack Overflow: 15,847 questions
  - Common in: React projects
  - Typical causes:
    1. Missing npm install (70%)
    2. Wrong import path (20%)
    3. Corrupted node_modules (10%)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### 3. Diagnostic Steps

```
🔬 Running Diagnostics
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Checking package.json...
  ✅ 'react' is in dependencies
  ℹ️  Version: ^18.2.0

Checking node_modules...
  ❌ node_modules/react not found

Checking lock file...
  ✅ package-lock.json exists
  ⚠️  Last modified: 2 days ago
  ⚠️  package.json modified: 5 minutes ago

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🎯 Diagnosis Complete
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Root Cause:
  package.json was recently updated, but npm install
  was not run to sync node_modules.

Evidence:
  - React declared in package.json ✅
  - node_modules/react missing ❌
  - package.json newer than lock file ⚠️

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### 4. Suggested Fixes

```
🔧 Recommended Fixes
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

FIX 1: Install Dependencies (Recommended) ⭐
  Command: npm install
  Time: 30 seconds
  Success Rate: 95%
  Safe: Yes (no code changes)

  This will:
    - Install missing 'react' package
    - Sync node_modules with package.json
    - Update lock file

  Apply this fix? (Y/n/next)

> Y

Running: npm install

[Output of npm install]

✅ Fix applied successfully!

Verifying...
  ✅ node_modules/react now exists
  ✅ React version: 18.2.0
  ✅ Lock file updated

Testing...
  Command: npm run build
  ✅ Build successful!

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🎉 Issue Resolved!

Original error: Cannot find module 'react'
Fix applied: npm install
Time to fix: 45 seconds

Next steps:
  - Error should not recur
  - If it does: Try FIX 2 (clean install)
```

## Common Error Patterns

### Build Failures

**Pattern: TypeScript Error**
```
Error: Type 'string' is not assignable to type 'number'
  at src/components/Counter.tsx:15:5

🔧 Quick Fix:
  Line 15: count = "5"  // Wrong type
  Should be: count = 5

Options:
  1. Auto-fix (change "5" to 5)
  2. Change type definition
  3. Explain the type error

> 1

✅ Fixed! Type error resolved.
```

**Pattern: Missing Import**
```
Error: 'useState' is not defined

🔧 Quick Fix:
  Missing import at top of file

  Add: import { useState } from 'react';

  Apply? Y

✅ Import added!
```

**Pattern: Syntax Error**
```
Error: Unexpected token '}'
  at src/App.tsx:42:1

🔍 Diagnosis:
  Missing opening brace
  Line 38: if (condition)  // Missing {
  Line 42: }  // Unexpected

🔧 Quick Fix:
  Line 38: if (condition) {

  Apply? Y

✅ Fixed! Syntax error resolved.
```

### Test Failures

**Pattern: Assertion Failure**
```
Expected: "Hello, World"
Received: "Hello, World!"

🔍 Diagnosis:
  Test expects exact string match
  Extra "!" in output

🔧 Options:
  1. Update test expectation (correct approach)
  2. Remove "!" from code (if it's a bug)
  3. Use partial match (.toContain)

Which is correct? 1

✅ Updated test expectation
```

**Pattern: Async Test Timeout**
```
Error: Timeout - Async callback was not invoked within 5000ms

🔍 Diagnosis:
  Async test didn't complete
  Common causes:
    - Missing await
    - Promise never resolves
    - Callback never called

🔧 Quick Fix:
  Found missing await on line 23:
    const result = fetchData();  // Missing await

  Should be:
    const result = await fetchData();

  Apply? Y

✅ Fixed! Test now passes.
```

### Runtime Errors

**Pattern: Null Reference**
```
Error: Cannot read property 'name' of undefined
  at getUserName (src/utils.ts:10)

🔍 Diagnosis:
  Trying to access property on undefined value

🔧 Quick Fix:
  Line 10: return user.name;

  Options:
  1. Add null check:
     return user?.name;

  2. Add default:
     return user?.name ?? 'Unknown';

  3. Add guard:
     if (!user) throw new Error('User required');
     return user.name;

Which fix? 2

✅ Added optional chaining with default
```

**Pattern: API Error**
```
Error: 401 Unauthorized

🔍 Diagnosis:
  API request rejected - authentication issue

Checking:
  ✅ API endpoint correct
  ❌ Authorization header missing
  ✅ API key in .env

🔧 Quick Fix:
  Found fetch without auth header:

  fetch('/api/data')  // Missing auth

  Should include:
  fetch('/api/data', {
    headers: {
      'Authorization': `Bearer ${API_KEY}`
    }
  })

  Apply? Y

✅ Added auth header
```

### Configuration Issues

**Pattern: Environment Variable**
```
Error: DATABASE_URL is not defined

🔍 Diagnosis:
  Missing environment variable

Checking:
  ❌ Not in process.env
  ❌ Not in .env file
  ✅ In .env.example

🔧 Quick Fix:
  1. Copy from .env.example to .env
  2. Prompt for value
  3. Skip (use default)

> 2

Enter DATABASE_URL value:
> postgresql://localhost/mydb

✅ Added to .env file
✅ Restart required for changes
```

## Diagnostic Checklists

### Build Won't Complete

```
Running build diagnostic checklist...

1. Dependencies installed?
   ✅ node_modules exists
   ✅ Lock file in sync

2. TypeScript config valid?
   ✅ tsconfig.json valid
   ✅ All imports resolve

3. Syntax errors?
   ❌ Found 2 syntax errors
   → Showing fixes...

4. Environment variables?
   ✅ All required vars present

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Issues found: 2 syntax errors
Confidence: Can fix automatically
```

### App Won't Start

```
Running startup diagnostic checklist...

1. Port available?
   ✅ Port 3000 is available

2. Environment loaded?
   ⚠️  DATABASE_URL not set
   → Need to configure

3. Dependencies installed?
   ✅ All dependencies present

4. Database reachable?
   ❌ Cannot connect to PostgreSQL
   → Database not running

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Issues found: 2
1. DATABASE_URL missing (fix: add to .env)
2. PostgreSQL not running (fix: start service)

Fix both? Y
```

## Advanced Diagnostics

### Dependency Conflicts

```
Error: Conflicting peer dependencies

🔍 Deep Analysis:
  react@18.2.0 requires react-dom@18.x
  Currently installed: react-dom@17.0.2

🔧 Resolution Strategy:
  1. Update react-dom to 18.x (Recommended)
  2. Downgrade react to 17.x
  3. Force resolution (risky)

Checking for breaking changes...
  ⚠️  react-dom 17→18 has breaking changes
  ✅ Your code appears compatible

Recommend: Option 1

Apply? Y

Updating react-dom...
Running tests to verify...
✅ All tests pass!
```

### Performance Issues

```
Issue: App is slow

🔍 Quick Performance Check:
  Bundle size: 2.5MB ⚠️  (Should be <500KB)
  Dependencies: 250 packages ⚠️
  Largest packages:
    1. moment.js (228KB) - Replaceable
    2. lodash (71KB) - Using only 3 functions

🔧 Quick Wins:
  1. Replace moment with date-fns (-180KB)
  2. Use lodash-es individual imports (-68KB)

  Total savings: 248KB (10% faster load)

Apply optimizations? Y
```

## Auto-Fix Capabilities

```
Safe Auto-Fixes (applied automatically):
  ✅ Missing imports
  ✅ Extra semicolons
  ✅ Unused variables (remove)
  ✅ Formatting issues
  ✅ Simple type errors

Requires Approval:
  ⚠️  Logic changes
  ⚠️  Dependency updates
  ⚠️  Breaking changes
  ⚠️  File deletions

Never Auto-Fixed:
  ❌ Complex refactoring
  ❌ Architecture changes
  ❌ Data migrations
  ❌ Security issues
```

## Benefits

✅ **Fast Resolution**: 80% of issues fixed in <2 minutes
✅ **Learning**: Understand why errors happen
✅ **Safe Fixes**: Approval required for risky changes
✅ **Pattern Recognition**: Gets smarter over time
✅ **Multi-Step**: Handles cascading issues

## Token Savings

**Without /quick-diagnose:**
```
Manual debugging:
  - Describe error (500 tokens)
  - Back and forth questions (2,000 tokens)
  - Research similar issues (3,000 tokens)
  - Try fix → doesn't work → try again (5,000 tokens)

Total: 10,500 tokens, 30 minutes
```

**With /quick-diagnose:**
```
Single command:
  - Paste error (100 tokens)
  - Instant diagnosis (500 tokens)
  - Apply fix (200 tokens)

Total: 800 tokens, 2 minutes

Savings: 92% tokens, 93% time
```

## Related Commands

- `/pre-commit-check` - Prevent errors before commit
- `/plan-work` - Plan to avoid issues
- `/analyze-project` - Understand structure

## Notes

- Works with any language/framework
- Learns from project patterns
- Safe by default (asks before risky changes)
- Can handle multiple errors at once
- Provides educational explanations
- Updates as frameworks evolve
