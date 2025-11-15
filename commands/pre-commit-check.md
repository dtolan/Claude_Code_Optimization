---
description: Run pre-commit quality checks
model: haiku
---

Run comprehensive pre-commit quality checks: tests, linting, type checking, and more.

## Purpose

Catch issues before they reach version control. Runs all quality checks in optimal order, provides clear results, and blocks commit if critical issues found.

## When to Use

**Use /pre-commit-check:**
- Before every commit (make it a habit)
- After significant changes
- Before creating pull requests
- When unsure if code is ready

**Auto-run:**
- Can be configured as git pre-commit hook
- Runs automatically before git commit

## Process

### 1. Pre-Flight Check

```
🚦 Pre-Commit Quality Check
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Detecting changed files...
  Modified: 5 files
  Added: 2 files
  Deleted: 0 files

  Files to check:
    - src/components/Button.tsx
    - src/components/Button.test.tsx
    - src/utils/format.ts
    - src/utils/format.test.ts
    - package.json
    - README.md (docs - skip checks)
    - CHANGELOG.md (docs - skip checks)

Code files to validate: 5

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Running checks...
```

### 2. Check Execution

```
CHECK 1/6: Type Checking
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Running: tsc --noEmit

⏳ Checking types...
✅ PASS - No type errors found

Time: 2.3s

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

CHECK 2/6: Linting
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Running: eslint src/

⏳ Linting code...
⚠️  WARN - 3 warnings found

Warnings:
  src/components/Button.tsx:15:7
    → 'color' is assigned a value but never used

  src/utils/format.ts:23:1
    → Missing return type on exported function

  src/utils/format.ts:45:3
    → Prefer const over let

🔧 Auto-fixable: 1 warning

Apply auto-fix? (Y/n)
> Y

✅ Fixed 1 warning automatically

Remaining warnings: 2 (non-critical)

Time: 1.8s

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

CHECK 3/6: Formatting
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Running: prettier --check src/

⏳ Checking code formatting...
❌ FAIL - 2 files need formatting

Files:
  - src/components/Button.tsx
  - src/utils/format.ts

🔧 Auto-fix available

Apply formatting? (Y/n)
> Y

✅ Formatted 2 files

Time: 0.5s

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

CHECK 4/6: Tests
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Running: npm test -- --changedSince=HEAD

⏳ Running tests for changed files...

Test Suites: 2 passed, 2 total
Tests:       8 passed, 8 total
Coverage:    95.2% (target: 80%)

✅ PASS - All tests passed

Time: 4.2s

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

CHECK 5/6: Security Audit
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Running: npm audit

⏳ Checking for vulnerabilities...

Found: 0 vulnerabilities

✅ PASS - No security issues

Time: 1.1s

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

CHECK 6/6: Build Test
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Running: npm run build

⏳ Testing production build...

Build completed successfully
Bundle size: 245KB (within 500KB limit)

✅ PASS - Build successful

Time: 8.7s

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### 3. Results Summary

```
📊 Check Results Summary
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Check              Status    Time    Details
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Type Checking      ✅ PASS   2.3s    0 errors
Linting            ⚠️  WARN   1.8s    2 warnings
Formatting         ✅ PASS   0.5s    Auto-fixed
Tests              ✅ PASS   4.2s    8/8 passed
Security Audit     ✅ PASS   1.1s    0 vulns
Build Test         ✅ PASS   8.7s    245KB

Total Time: 18.6s

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Overall: ✅ PASS (2 non-critical warnings)

Warnings (non-blocking):
  ⚠️  Unused variable 'color' (can fix later)
  ⚠️  Missing return type annotation (style issue)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✅ Safe to commit!

Next steps:
  1. Review the 2 warnings (optional)
  2. Stage your changes: git add .
  3. Commit: git commit -m "your message"

Or let me create the commit? (Y/n)
```

## Failure Scenarios

### Critical Failures

```
❌ CRITICAL FAILURES - Cannot commit!
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Type Checking: ❌ FAIL
  Error: Type 'string' is not assignable to type 'number'
  Location: src/components/Button.tsx:15:7

  15 |   const count: number = "5";
     |         ^^^^^

Tests: ❌ FAIL
  Failed: 2 of 10 tests
  - Button component should render correctly
  - formatNumber should handle decimals

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🚫 COMMIT BLOCKED

You must fix these issues before committing.

Options:
  1. Fix issues now (recommended)
  2. Show detailed error info
  3. Skip checks (not recommended)

> 1

[Launches /quick-diagnose for each error]
```

### Warnings (Non-Blocking)

```
⚠️  WARNINGS FOUND - Review recommended
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

These won't block your commit, but should be addressed:

Linting:
  ⚠️  3 style violations
  ⚠️  1 potential bug (unused variable)

Coverage:
  ⚠️  New code coverage: 72% (target: 80%)
  📁 src/utils/format.ts needs more tests

Bundle Size:
  ⚠️  Bundle grew by 50KB
  💡 Consider lazy loading

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Proceed with commit? (Y/n/fix)
```

## Customizable Checks

### Project-Specific Config

Detects checks from project configuration:

```
Detected check configuration:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

From package.json scripts:
  ✅ test - npm test
  ✅ lint - npm run lint
  ✅ format - npm run format
  ✅ build - npm run build
  ✅ type-check - tsc --noEmit

From .pre-commit-config (if exists):
  ✅ Security audit
  ✅ Bundle size check
  ✅ Accessibility tests

Custom checks: 0

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Running all detected checks...
```

### Skip Specific Checks

```
/pre-commit-check --skip-tests

⏭️  Skipping: Tests
Running: Type checking, linting, formatting, build

[Faster execution when tests already verified]
```

### Check Modes

```
Modes:
  --quick    : Type check + lint only (30 seconds)
  --standard : + tests + format (2 minutes) [default]
  --full     : + build + security + performance (5 minutes)
  --minimal  : Type check only (10 seconds)

Usage:
  /pre-commit-check --quick
  /pre-commit-check --full
```

## Integration Options

### Git Hook Setup

```
Would you like to set up automatic pre-commit checks?
This will run /pre-commit-check before every git commit.

> Y

Creating .git/hooks/pre-commit...

#!/bin/bash
# Run Claude Code pre-commit checks
claude-code /pre-commit-check

✅ Git hook installed!

Now git commit will automatically run these checks.

To bypass: git commit --no-verify (use sparingly)
```

### CI/CD Integration

```
Generate CI/CD configuration?

> Y

Which CI platform?
  1. GitHub Actions
  2. GitLab CI
  3. CircleCI
  4. Jenkins

> 1

Creating .github/workflows/quality-check.yml...

✅ Created GitHub Actions workflow

This will run the same checks on every PR.
```

## Smart Optimizations

### Incremental Checks

```
Smart Mode: Only checking changed files
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Changed: 2 files
  - src/components/Button.tsx
  - src/components/Button.test.tsx

Type checking: Only these 2 files (not whole project)
Tests: Only Button.test.tsx (not all 150 tests)
Linting: Only these 2 files

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Estimated time: 8s (vs 45s for full check)
```

### Parallel Execution

```
Running checks in parallel...
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

⚡ Parallel Group 1 (independent):
  - Type checking
  - Linting
  - Formatting

⚡ Parallel Group 2 (after Group 1):
  - Tests (need type check to pass)
  - Build (needs clean code)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Time saved: 12s (vs sequential execution)
```

### Cached Results

```
Using cached results for unchanged files...
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Type checking:
  ✅ 15 files cached (unchanged since last check)
  🔄 2 files rechecked

Tests:
  ✅ 8 test suites cached
  🔄 1 test suite re-run

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Time: 3.2s (vs 18.6s without cache)
```

## Check Categories

### Always Run (Critical)
- ✅ Type checking
- ✅ Tests
- ✅ Build verification

### Usually Run (Standard)
- ✅ Linting
- ✅ Formatting
- ✅ Security audit

### Optional (Full Mode)
- Performance benchmarks
- Bundle size analysis
- Accessibility tests
- Dependency freshness
- Documentation build
- Visual regression tests

## Advanced Features

### Fix Cascade

```
Auto-fixing issues in optimal order...
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Format code (fixes style issues)
   ✅ Fixed

2. Re-run linting (fewer warnings after format)
   ✅ 3 warnings → 1 warning

3. Auto-fix remaining lint issues
   ✅ 1 warning fixed

4. Re-run type check (in case fixes changed types)
   ✅ Still passes

5. Re-run tests (verify fixes didn't break anything)
   ✅ All tests pass

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

All issues auto-fixed! No manual work needed.
```

### Detailed Reports

```
Generate detailed report? (Y/n)

> Y

Creating reports/pre-commit-2025-01-14.md...

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Pre-Commit Check Report
Date: 2025-01-14 15:30:45
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Files Changed: 5
Checks Run: 6
Issues Found: 0 critical, 2 warnings
Auto-Fixed: 3 issues
Time: 18.6s

[Detailed breakdown of each check]

✅ Saved to reports/pre-commit-2025-01-14.md
```

## Benefits

✅ **Catch Issues Early**: Before they reach code review
✅ **Fast Feedback**: Know immediately if code is ready
✅ **Consistent Quality**: Same checks every time
✅ **Auto-Fix**: Many issues fixed automatically
✅ **Team Standards**: Everyone uses same checks
✅ **CI/CD Alignment**: Same checks locally and in CI

## Token Savings

**Without /pre-commit-check:**
```
Commit code → CI fails → Pull failed build logs
Debug CI failure → Try again → Fail again
Multiple iterations

Total: 10,000-20,000 tokens, 1-2 hours
```

**With /pre-commit-check:**
```
Run checks locally → Fix issues → Commit clean code
CI passes on first try

Total: 500-1,000 tokens, 5-10 minutes

Savings: 95% tokens, 90%+ time
```

## Related Commands

- `/quick-diagnose` - When checks fail, diagnose quickly
- `/plan-work` - Plan before coding to reduce failures
- `/context-status` - Check if ready for quality check

## Notes

- Runs only on changed files by default
- Can be configured per project
- Integrates with existing tools (ESLint, Prettier, etc.)
- Respects .gitignore
- Cacheable results for speed
- Works with any language/framework
- Can be added to git hooks
- Provides detailed reports
- Auto-fixes safe issues
