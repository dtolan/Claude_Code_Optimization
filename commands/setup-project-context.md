---
description: Initialize project CLAUDE.md with detected conventions
model: haiku
---

Initialize project-level CLAUDE.md with detected conventions through interactive Q&A.

## Purpose

One-time setup that creates a comprehensive project CLAUDE.md based on detected patterns and user input. This file ensures Claude consistently follows your project's conventions, architecture, and preferences across all sessions.

## Difference from /project-init

**`/project-init`:**
- Focuses on **tool paths** and **commands**
- Detects: Python path, npm path, test commands
- Technical configuration
- Quick setup (5-10 questions)

**`/setup-project-context`:**
- Focuses on **conventions** and **architecture**
- Detects: Code patterns, naming conventions, architecture
- Development standards
- Comprehensive setup (15-20 questions)

**Best Practice**: Run both commands
```
1. /project-init          # Configure tools & commands
2. /setup-project-context # Configure conventions & patterns
```

## Process

### 1. Detect Project Patterns

**Automatic Detection:**
```
Analyzing project structure...
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Detected:
  ✅ Language: TypeScript
  ✅ Framework: React 18.2
  ✅ Build Tool: Vite
  ✅ Testing: Jest + React Testing Library
  ✅ Linting: ESLint + Prettier
  ✅ State Management: Zustand

Analyzing code conventions...
  ✅ Component naming: PascalCase
  ✅ Function naming: camelCase
  ✅ File structure: Colocation (components + tests)
  ✅ Import order: External → Internal → Relative

Architecture Pattern: Layered (Components → Services → Utils)
```

### 2. Interactive Configuration

**Code Style & Conventions:**
```
❓ Component structure preference?
  1. Functional components only
  2. Class components allowed
  3. Mixed (case-by-case)

> 1

❓ TypeScript strictness?
  1. Strict mode (recommended)
  2. Standard
  3. Loose

> 1

❓ File naming convention?
  1. kebab-case.tsx
  2. PascalCase.tsx
  3. camelCase.tsx

> 1

❓ Test file location?
  1. Colocated (__tests__ or *.test.tsx next to source)
  2. Separate tests/ directory
  3. Mixed

> 1
```

**Import & Module Conventions:**
```
❓ Import order preference?
  1. Auto-detected (External → Internal → Relative)
  2. Alphabetical
  3. Custom order

> 1

❓ Path aliasing?
  Examples detected:
    - @/components
    - @/utils
    - @/types

  Use these? (Y/n)

> Y
```

**Architecture Patterns:**
```
❓ State management approach?
  Detected: Zustand for global, useState for local

  Continue this pattern? (Y/n)

> Y

❓ API integration pattern?
  1. Services layer (detected in src/services/)
  2. Direct fetch in components
  3. Custom hooks

> 1

❓ Error handling strategy?
  1. Try/catch with toast notifications
  2. Error boundaries
  3. Both (recommended)

> 3
```

**Documentation & Comments:**
```
❓ Code comment style?
  1. JSDoc for public APIs
  2. Inline comments for complex logic
  3. Both (recommended)
  4. Minimal (code should be self-documenting)

> 3

❓ Component documentation?
  1. Props documented with JSDoc
  2. README per feature
  3. Both
  4. None

> 1
```

**Git & Version Control:**
```
❓ Branch naming convention?
  1. feature/*, bugfix/*, hotfix/*
  2. username/description
  3. ticket-number-description
  4. Custom

> 1

❓ Commit message format?
  1. Conventional Commits (type(scope): message)
  2. Simple descriptive messages
  3. Custom format

> 1
```

**Testing Standards:**
```
❓ Test coverage goal?
  1. 80%+ (strict)
  2. 60%+ (moderate)
  3. 40%+ (basic)
  4. No specific target

> 1

❓ Testing approach?
  1. Unit tests for all business logic
  2. Integration tests for critical flows
  3. E2E tests for key user journeys
  4. All of the above (recommended)

> 4

❓ Test before commit?
  1. Yes - always run tests
  2. Only for critical files
  3. No - run in CI only

> 1
```

### 3. Generate CLAUDE.md

```
Generating project CLAUDE.md...

Configuration Summary:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Code Style:
  - TypeScript strict mode
  - Functional components only
  - kebab-case file naming
  - Colocated tests

Architecture:
  - Layered (Components → Services → Utils)
  - Zustand for global state
  - useState for local state
  - Services layer for API calls
  - Error boundaries + try/catch

Standards:
  - 80%+ test coverage
  - JSDoc for public APIs
  - Conventional Commits
  - Always run tests before commit

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Checking for existing CLAUDE.md...
[Not found / Found - offer to merge]

Creating ./CLAUDE.md...
✅ Created successfully!
```

### 4. Show Preview

```
📄 Generated CLAUDE.md Preview:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

# MyProject - Development Standards

## 🏗️ Architecture

**Pattern**: Layered Architecture
- **Components** (src/components/): Presentation layer
- **Services** (src/services/): Business logic & API integration
- **Utils** (src/utils/): Shared functionality

**State Management**:
- Global state: Zustand stores
- Server state: React Query
- Local state: useState hooks

## 📝 Code Conventions

### File Naming
- Components: `kebab-case.tsx`
- Tests: `component-name.test.tsx` (colocated)
- Utilities: `kebab-case.ts`

### Component Structure
```tsx
// Functional components only
// Props interface with JSDoc
// TypeScript strict mode

interface MyComponentProps {
  /** User ID for data fetching */
  userId: string;
}

export const MyComponent: React.FC<MyComponentProps> = ({ userId }) => {
  // Implementation
};
```

### Import Order
1. External dependencies (react, third-party)
2. Internal modules (@/components, @/services)
3. Relative imports (./utils, ./types)
4. Styles

[... full preview ...]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Looks good? (Y/n)
```

## Generated CLAUDE.md Structure

The command creates a comprehensive project CLAUDE.md:

```markdown
# [PROJECT_NAME] - Development Standards

> [DESCRIPTION]

## 🏗️ Architecture

**Pattern**: [Detected or Selected]
- Component structure
- State management approach
- Data flow patterns
- Module organization

## 📝 Code Conventions

### File Naming
- Components: [convention]
- Tests: [convention]
- Utils: [convention]

### Component Structure
- Functional/Class preference
- Props documentation
- Hook usage patterns

### Naming Conventions
- Components: PascalCase
- Functions: camelCase
- Constants: UPPER_CASE
- Files: kebab-case

### Import Organization
1. [Detected order]
2. Path aliases usage
3. Style imports

## 🧪 Testing Standards

### Coverage Goals
- Target: [X]%
- Critical paths: 100%
- Utilities: [X]%

### Testing Approach
- Unit tests: [when/how]
- Integration tests: [when/how]
- E2E tests: [when/how]

### Test Structure
```typescript
describe('ComponentName', () => {
  it('should [behavior]', () => {
    // Arrange
    // Act
    // Assert
  });
});
```

## 🔧 Development Workflow

### Branch Naming
- Feature: `feature/description`
- Bugfix: `bugfix/description`
- Hotfix: `hotfix/description`

### Commit Messages
```
type(scope): description

Types: feat, fix, refactor, test, docs, chore
```

### Before Commit
- [ ] Run tests (`npm test`)
- [ ] Run linter (`npm run lint`)
- [ ] Format code (`npm run format`)
- [ ] TypeScript checks pass

## 🚨 Error Handling

### Component Errors
- Error boundaries for component trees
- Graceful degradation
- User-friendly error messages

### API Errors
```typescript
try {
  const result = await apiCall();
  return result;
} catch (error) {
  toast.error(getUserMessage(error));
  logError(error);
  throw error; // Re-throw if caller needs to handle
}
```

## 📚 Documentation

### Code Comments
- JSDoc for all exported functions/components
- Inline comments for complex logic only
- Keep comments up-to-date

### Component Props
```typescript
interface Props {
  /** Description of what this prop does */
  propName: string;
}
```

## 🎯 Quality Standards

### TypeScript
- Strict mode enabled
- No `any` types without justification
- Explicit return types for functions

### Performance
- Memoize expensive calculations
- Lazy load routes/components
- Optimize re-renders (React.memo, useMemo)

### Security
- Sanitize user input
- Avoid XSS vulnerabilities
- Validate API responses
- No sensitive data in client code

---

*Generated by /setup-project-context*
*Last updated: [DATE]*
```

## Detection Methods

**Framework Detection:**
- package.json → dependencies
- File patterns (*.vue, *.tsx, etc.)
- Config files (next.config.js, vite.config.ts)

**Convention Detection:**
- Sample 10-15 files from codebase
- Analyze naming patterns
- Detect import order
- Identify test structure
- Find common patterns

**Architecture Detection:**
- Directory structure analysis
- Import graph analysis
- Common patterns (MVC, layered, etc.)

## Use Cases

### New Team Member Onboarding

```
Day 1: Run /setup-project-context

Result:
  - Comprehensive standards document
  - Clear conventions to follow
  - Architecture understanding
  - Testing requirements

Instead of: Weeks of code review feedback
```

### Project Handoff

```
Taking over existing project:

/setup-project-context

Result:
  - Auto-detects existing patterns
  - Documents what team already does
  - New dev follows same conventions

Prevents: Introducing inconsistent code
```

### Standardization

```
Team hasn't documented conventions:

/setup-project-context

Result:
  - Analyzes current codebase
  - Extracts common patterns
  - Creates documentation
  - Team can review and adjust

Enables: Consistent development
```

## Integration with Other Commands

**Recommended Workflow:**

```
New Project Setup:
1. /analyze-project           # Understand what exists
2. /project-init              # Configure tools
3. /setup-project-context     # Configure conventions
4. Commit CLAUDE.md to git    # Share with team

Result: Fully configured project, ready for development
```

**Updating Existing Project:**

```
Established Project:
1. /setup-project-context     # Generate from existing code
2. Review generated CLAUDE.md # Adjust if needed
3. Commit to git              # Team alignment

Result: Documented standards from existing patterns
```

## Benefits

✅ **One-time Setup**: Configure once, applies forever
✅ **Consistent Code**: All devs follow same patterns
✅ **Auto-Detection**: Learns from existing code
✅ **Team Alignment**: Share CLAUDE.md via git
✅ **Context Preservation**: Survives `/clear` and restarts
✅ **Onboarding**: New devs get standards immediately

## Token Savings

**Without /setup-project-context:**
```
Every session:
  "Use functional components..."           (100 tokens)
  "File naming is kebab-case..."           (80 tokens)
  "Import order is external then..."       (120 tokens)
  "Test coverage should be 80%..."         (90 tokens)
  "Follow layered architecture..."         (150 tokens)

Total per session: ~540 tokens
Over 20 sessions: ~10,800 tokens
```

**With /setup-project-context:**
```
One-time setup: ~2,000 tokens
Loaded automatically: 0 tokens per session
CLAUDE.md loaded once: ~1,500 tokens (shared across all sessions)

Total: ~3,500 tokens
Savings: 67% reduction
```

## Related Commands

- `/project-init` - Configure tool paths and commands
- `/analyze-project` - Understand project structure
- `/memory` - View current CLAUDE.md

## Notes

- Run from project root directory
- Existing CLAUDE.md will be backed up
- Can re-run to update conventions
- Detected patterns can be overridden interactively
- Generated file is markdown (easy to edit manually)
- Commit to git for team consistency
