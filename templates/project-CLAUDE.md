# Project-Level Claude Code Configuration

This file provides project-specific context that overrides user-level settings. Place this in your project root or `.claude/CLAUDE.md`.

**Keep this under 5,000 tokens - focus on project-unique information only.**

---

## ⚙️ Runtime Environment & Tool Paths

**CRITICAL: Claude checks this section FIRST for tool paths.**

When specified, Claude MUST use these exact paths for all commands. This prevents "command not found" errors and eliminates the need to specify full paths repeatedly.

### Python
```bash
# Full path to Python interpreter
# Example Windows: C:\Python311\python.exe
# Example Mac/Linux: /usr/local/bin/python3.11
[NOT_CONFIGURED]
```

### Node.js
```bash
# Full path to Node.js runtime
# Example Windows: C:\Program Files\nodejs\node.exe
# Example Mac/Linux: /usr/local/bin/node
[NOT_CONFIGURED]
```

### npm / Package Manager
```bash
# Full path to npm or yarn/pnpm
# Example: C:\Program Files\nodejs\npm.cmd
[NOT_CONFIGURED]
```

### Java
```bash
# Full path to Java JDK
# Example Windows: C:\Program Files\Java\jdk-17\bin\java.exe
# Example Mac/Linux: /usr/lib/jvm/java-17/bin/java
[NOT_CONFIGURED]
```

### Build Tools (Maven/Gradle)
```bash
# Full path to build tool
# Example: ./gradlew (project-local wrapper)
# Example: C:\tools\apache-maven-3.9.0\bin\mvn.cmd
[NOT_CONFIGURED]
```

### Other Tools
```bash
# Add any other critical tool paths here
# Format: One path per line, with descriptive comment
# Example:
# Ruby: /usr/local/bin/ruby
# Go: /usr/local/go/bin/go
# Rust: /usr/local/bin/rustc
```

### Path Resolution Rules

**How Claude uses these paths:**

1. ✅ **Check project CLAUDE.md FIRST** - Looks for tool path in this section
2. ✅ **Use exact path if specified** - Never uses bare commands like `python` or `node`
3. ❌ **If [NOT_CONFIGURED]** - Asks user for path and offers to save it here
4. 💾 **Persist the answer** - Once saved, never asks again for this project

**To configure a tool path:**
- Use `/configure-tool <toolname> <path>` - Quick command to set and save
- Or manually edit this section and specify full paths
- Or run `/project-init` for interactive setup

**Benefits:**
- ✅ Never specify full path again in this project
- ✅ Survives `/clear` and new sessions
- ✅ Team consistency when committed to git
- ✅ Different projects can use different tool versions

---

## 📋 Project Overview

**Project Name:** [Your project name]

**Description:** [Brief 1-2 sentence description]

**Repository:** [GitHub URL or relevant link]

---

## 🛠️ Tech Stack

**Frontend:**
- Framework: [e.g., React 18, Vue 3, Angular, Svelte]
- Language: [e.g., TypeScript, JavaScript]
- Styling: [e.g., Tailwind CSS, styled-components, CSS Modules]
- State Management: [e.g., Redux, Zustand, Context API]

**Backend:**
- Runtime: [e.g., Node.js, Deno, Bun]
- Framework: [e.g., Express, Fastify, NestJS, Next.js API routes]
- Language: [e.g., TypeScript, JavaScript, Python]

**Database:**
- Type: [e.g., PostgreSQL, MongoDB, MySQL, SQLite]
- ORM/Query Builder: [e.g., Prisma, TypeORM, Mongoose, Drizzle]

**Testing:**
- Unit: [e.g., Jest, Vitest]
- Integration: [e.g., Supertest, Playwright]
- E2E: [e.g., Cypress, Playwright]

**Other Tools:**
- Linter: [e.g., ESLint]
- Formatter: [e.g., Prettier]
- Package Manager: [e.g., npm, yarn, pnpm]
- Bundler: [e.g., Vite, Webpack, Turbopack]

---

## 📁 Project Structure

```
project-root/
├── src/                    # Source code
│   ├── components/         # React components
│   ├── pages/              # Page components
│   ├── services/           # Business logic & API clients
│   ├── utils/              # Helper functions
│   ├── hooks/              # Custom React hooks
│   ├── types/              # TypeScript type definitions
│   └── styles/             # Global styles
├── public/                 # Static assets
├── tests/                  # Test files
├── docs/                   # Documentation
└── scripts/                # Build/deployment scripts
```

**Key Directories:**
- Primary code: `src/`
- Tests: `tests/` or `__tests__/` or co-located with source
- Configuration: Root directory
- Build output: `dist/` or `build/` (gitignored)

**Important Files:**
- Main entry: `src/index.ts` or `src/main.ts`
- API routes: `src/routes/` or `src/api/`
- Database schema: `prisma/schema.prisma` or `src/db/schema.ts`

---

## 🚀 Essential Commands

### Development

```bash
# Start dev server
npm run dev

# Run in watch mode
npm run watch

# Start with debugging
npm run dev:debug
```

### Building

```bash
# Production build
npm run build

# Build for staging
npm run build:staging

# Type checking only
npm run type-check
```

### Testing

```bash
# Run all tests
npm test

# Run tests in watch mode
npm run test:watch

# Run tests with coverage
npm run test:coverage

# Run specific test file
npm test -- path/to/test.spec.ts

# Run E2E tests
npm run test:e2e
```

### Linting & Formatting

```bash
# Lint all files
npm run lint

# Lint and auto-fix
npm run lint:fix

# Format all files
npm run format

# Check formatting
npm run format:check
```

### Database

```bash
# Run migrations
npm run db:migrate

# Generate Prisma client
npm run db:generate

# Seed database
npm run db:seed

# Reset database
npm run db:reset
```

### Other

```bash
# Clean build artifacts
npm run clean

# Run pre-commit checks
npm run pre-commit

# Generate documentation
npm run docs
```

---

## 📐 Code Style & Conventions

### Naming Conventions

**Files:**
- Components: `PascalCase.tsx` (e.g., `UserProfile.tsx`)
- Utilities: `camelCase.ts` (e.g., `formatDate.ts`)
- Tests: `*.test.ts` or `*.spec.ts`
- Types: `*.types.ts` or `*.d.ts`

**Code:**
- Variables/Functions: `camelCase`
- Classes/Components: `PascalCase`
- Constants: `UPPER_SNAKE_CASE`
- Private properties: `_leadingUnderscore` (if used)

### Code Organization

**Component Structure (React example):**
```tsx
// 1. Imports (grouped: external, internal, types, styles)
// 2. Types/Interfaces
// 3. Component definition
// 4. Exports
```

**Function Order:**
1. Main exported functions
2. Helper functions
3. Internal utilities

### TypeScript Standards

- **Strict mode enabled** - No `any` without justification
- **Explicit return types** for exported functions
- **Interface over type** for object shapes (or vice versa - pick one)
- **Proper null handling** - Use optional chaining and nullish coalescing

### Comments & Documentation

- **JSDoc for public APIs** - Functions, classes, important types
- **Inline comments** for complex logic only
- **TODO comments** format: `// TODO(author): Description`
- **Avoid obvious comments** - Code should be self-documenting

---

## 🏗️ Architecture Patterns

### Design Principles

1. **[e.g., Component composition over inheritance]**
2. **[e.g., Pure functions for business logic]**
3. **[e.g., Single responsibility principle]**
4. **[e.g., Dependency injection for testability]**

### Key Patterns

**State Management:**
- [e.g., "Use Zustand for global state"]
- [e.g., "Keep component-local state in useState"]
- [e.g., "Server state managed by React Query"]

**API Communication:**
- [e.g., "RESTful endpoints in /api"]
- [e.g., "Use axios instance with interceptors"]
- [e.g., "Error handling via custom error classes"]

**Error Handling:**
- [e.g., "Error boundaries for React components"]
- [e.g., "Try-catch in async functions"]
- [e.g., "Centralized error logging service"]

**Authentication:**
- [e.g., "JWT tokens in HTTP-only cookies"]
- [e.g., "Auth state in Context API"]
- [e.g., "Protected routes via HOC"]

---

## 🧪 Testing Standards

### Test Coverage Requirements

- **Minimum coverage:** [e.g., 80% for utils, 60% for components]
- **Critical paths:** [e.g., Must have 100% coverage for auth, payments]
- **Test types:** [e.g., Unit tests for logic, integration for API, E2E for flows]

### What to Test

**Always test:**
- Business logic and calculations
- API endpoints and data validation
- Authentication and authorization
- Error handling and edge cases

**Consider testing:**
- Complex component interactions
- State management logic
- Custom hooks

**Don't test:**
- Third-party libraries
- Simple pass-through functions
- Boilerplate code

### Test Structure

```typescript
describe('FeatureName', () => {
  describe('functionName', () => {
    it('should handle expected input correctly', () => {
      // Arrange
      // Act
      // Assert
    })

    it('should handle edge case', () => {
      // Test
    })

    it('should throw error for invalid input', () => {
      // Test
    })
  })
})
```

---

## 🔒 Security Guidelines

### Always Validate

- User input (sanitize and validate)
- API responses (type checking)
- Environment variables (fail fast if missing)
- File uploads (type, size, content)

### Never Expose

- API keys or secrets in client code
- Sensitive data in logs
- Internal error details to users
- Database connection strings

### Use Secure Patterns

- Parameterized queries (prevent SQL injection)
- Content Security Policy headers
- HTTPS only
- Secure cookie flags (httpOnly, secure, sameSite)

---

## 🐛 Common Issues & Solutions

### Issue 1: [Common problem description]

**Symptoms:** [What you'll see]

**Solution:** [How to fix]

**Prevention:** [How to avoid]

---

### Issue 2: [Another common problem]

**Symptoms:** [What you'll see]

**Solution:** [How to fix]

**Prevention:** [How to avoid]

---

## 🚧 Active Development Areas

**Current Sprint/Focus:**
- [e.g., "Implementing user dashboard"]
- [e.g., "Refactoring authentication system"]
- [e.g., "Adding payment integration"]

**Known Technical Debt:**
- [e.g., "API error handling needs standardization"]
- [e.g., "Test coverage in older modules"]
- [e.g., "Component prop types need refinement"]

**Upcoming Changes:**
- [e.g., "Migration to React Server Components"]
- [e.g., "Database schema refactor for analytics"]

---

## 📚 Important Documentation

**External References:**
- [API Documentation](link)
- [Design System](link)
- [Architecture Decision Records](link)
- [Deployment Guide](link)

**Referenced in Code:**
Use `@docs/filename.md` syntax in CLAUDE.md to include external docs on-demand.

---

## 🔄 Development Workflow

### Branch Strategy

- `main` - Production-ready code
- `develop` - Integration branch
- `feature/*` - New features
- `fix/*` - Bug fixes
- `hotfix/*` - Production fixes

### Before Committing

1. Run linter: `npm run lint`
2. Run tests: `npm test`
3. Type check: `npm run type-check`
4. Format code: `npm run format`

### Pull Request Requirements

- Descriptive title and description
- Link to related issue
- Tests included for new features
- Documentation updated if needed
- All CI checks passing

---

## ⚠️ Important Notes

### Do NOT Modify

- `vendor/` - Third-party dependencies
- `dist/` - Build output
- `node_modules/` - Dependencies
- `.github/workflows/` - CI/CD (unless explicitly requested)
- `migrations/` - Historical database migrations

### Requires Team Review

- Database schema changes
- API contract changes
- Authentication/authorization logic
- Payment processing code
- Infrastructure changes

### Performance Considerations

- [e.g., "Lazy load components on dashboard"]
- [e.g., "Paginate database queries > 100 rows"]
- [e.g., "Memoize expensive calculations"]

---

## 🎯 Project-Specific Optimization Rules

### File Reading Strategy

**Start with these files for context:**
1. `src/index.ts` - Application entry point
2. `package.json` - Dependencies and scripts
3. `tsconfig.json` - TypeScript configuration
4. [Other critical files]

**Avoid reading unless necessary:**
- Test files (unless debugging tests)
- Build artifacts
- Generated files
- Third-party code

### Task Prioritization

1. **Critical:** Security, data integrity, production bugs
2. **High:** User-facing features, performance issues
3. **Medium:** Refactoring, test coverage, documentation
4. **Low:** Nice-to-haves, cosmetic changes

---

## 📞 Team Contacts

**For Questions About:**
- Architecture: [Name/Slack/Email]
- Backend API: [Name/Slack/Email]
- Frontend: [Name/Slack/Email]
- DevOps: [Name/Slack/Email]
- Security: [Name/Slack/Email]

---

**Keep this file updated as the project evolves!**

**Last updated:** [Date]
