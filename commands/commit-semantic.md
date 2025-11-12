---
description: Generate semantic commit message from current changes
model: haiku
---

Generate a semantic commit message for the current changes.

## Process

1. **Review changes** using git diff if needed
2. **Analyze the nature** of changes (feat, fix, refactor, etc.)
3. **Create commit message** following semantic conventions
4. **Ask for approval** before committing

## Semantic Commit Format

```
<type>(<scope>): <brief description>

<detailed explanation if needed>

🤖 Generated with Claude Code
Co-Authored-By: Claude <noreply@anthropic.com>
```

## Types

- **feat**: New feature
- **fix**: Bug fix
- **refactor**: Code change that neither fixes bug nor adds feature
- **perf**: Performance improvement
- **style**: Formatting, missing semicolons, etc (no code change)
- **test**: Adding or updating tests
- **docs**: Documentation only
- **chore**: Maintenance (dependencies, config, etc.)
- **ci**: CI/CD changes
- **build**: Build system or dependencies

## Rules

1. **Brief description** (50 chars max)
   - Imperative mood: "add" not "added" or "adds"
   - No period at the end
   - Lowercase first letter

2. **Scope** (optional but recommended)
   - Component, file, or feature affected
   - Examples: (auth), (api), (ui), (database)

3. **Detailed explanation** (optional)
   - Why the change was made
   - What problem it solves
   - Any breaking changes or side effects

## Examples

```
feat(auth): add password reset functionality

Implements password reset via email token. Includes:
- Email template for reset links
- Token generation and validation
- Password update endpoint

🤖 Generated with Claude Code
Co-Authored-By: Claude <noreply@anthropic.com>
```

```
fix(api): prevent race condition in user creation

Race condition occurred when multiple requests tried to create
the same user simultaneously. Added database-level unique
constraint and proper error handling.

🤖 Generated with Claude Code
Co-Authored-By: Claude <noreply@anthropic.com>
```

```
refactor(utils): simplify date formatting logic

🤖 Generated with Claude Code
Co-Authored-By: Claude <noreply@anthropic.com>
```

## Output

1. Show the proposed commit message
2. List files that will be committed
3. Ask: "Create this commit?"
4. If approved, create the commit
5. Show git status after commit

## Note

Only create commit after explicit user approval.
