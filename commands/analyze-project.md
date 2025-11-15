---
description: Quick project architecture and tech stack discovery
model: sonnet
---

Rapidly analyze project structure, tech stack, patterns, and conventions without reading 50+ files.

## Purpose

Replace exploratory file-reading (30-40K tokens) with focused analysis (5-8K tokens). Provides comprehensive project overview for onboarding or planning work.

## Process

1. **Project Structure Analysis**
   - Identify root directory layout
   - Key directories (src, tests, config, etc.)
   - Entry points and main files
   - Build/config files

2. **Tech Stack Detection**
   - Primary language(s)
   - Framework(s) in use
   - Database/ORM
   - Testing framework
   - Build tools
   - Package manager

3. **Pattern Recognition**
   - Architecture pattern (MVC, layered, microservices, etc.)
   - Code organization patterns
   - Naming conventions
   - Module structure

4. **Important Files**
   - Configuration files
   - Environment setup
   - Documentation
   - Entry points

## Input Format

```
/analyze-project [optional-path]
/analyze-project
/analyze-project ./backend
/analyze-project src/
```

## Output Format

```
🔍 Project Analysis

Analyzing: [PATH]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📁 Project Structure
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Root: ./
├── src/                 # Source code
│   ├── components/      # React components
│   ├── pages/           # Page components
│   ├── services/        # API clients & business logic
│   ├── utils/           # Helper functions
│   └── types/           # TypeScript definitions
├── tests/               # Test files
├── public/              # Static assets
└── config/              # Configuration

Entry Points:
  - src/main.tsx         # Main application entry
  - src/App.tsx          # Root component

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🛠️  Tech Stack
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Language:      TypeScript 5.0
Framework:     React 18.2
Build Tool:    Vite 4.3
Package Mgr:   npm

Frontend:
  - React Router 6.x (routing)
  - TanStack Query (data fetching)
  - Zustand (state management)
  - Tailwind CSS (styling)

Backend/API:
  - Fetch API (HTTP client)
  - REST architecture

Testing:
  - Vitest (unit tests)
  - React Testing Library
  - Coverage: ~75%

Development:
  - ESLint (linting)
  - Prettier (formatting)
  - TypeScript strict mode

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🏗️  Architecture & Patterns
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Pattern: Layered Architecture
  - Components (presentation)
  - Services (business logic)
  - Utils (shared functionality)

Component Pattern:
  - Functional components with hooks
  - TypeScript interfaces for props
  - Separate styled components
  - Colocated tests (*.test.tsx)

State Management:
  - Zustand stores for global state
  - React Query for server state
  - Local state with useState

API Integration:
  - Services layer abstracts API calls
  - Type-safe API clients
  - Error handling centralized

Naming Conventions:
  - PascalCase for components
  - camelCase for functions
  - UPPER_CASE for constants
  - Interfaces prefixed with 'I' (IUserProps)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📋 Key Files
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Configuration:
  ✅ package.json        # Dependencies & scripts
  ✅ tsconfig.json       # TypeScript config
  ✅ vite.config.ts      # Build configuration
  ✅ tailwind.config.js  # Tailwind setup
  ✅ .eslintrc.js        # Linting rules

Environment:
  ✅ .env.example        # Environment template
  ⚠️  .env               # Local environment (not in git)

Documentation:
  ✅ README.md           # Project overview
  ⚠️  No API documentation found
  ⚠️  No architecture docs

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🎯 Quick Start Commands
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Install:    npm install
Dev Server: npm run dev
Build:      npm run build
Test:       npm run test
Lint:       npm run lint
Format:     npm run format

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
💡 Recommendations
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ Well-structured project
✅ Good separation of concerns
✅ TypeScript properly configured

Suggestions:
  ⚠️  Add API documentation
  ⚠️  Consider adding architecture diagram
  💡 Test coverage could be higher (75% → 85%+)
  💡 Add pre-commit hooks (Husky)

Tool Paths to Configure:
  Run: /configure-tool node [path]
  Run: /configure-tool npm [path]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✅ Analysis Complete

Tokens used: ~5,500 (vs ~35,000 for manual exploration)
Savings: ~84% token reduction

Next steps:
  1. Configure tool paths if needed
  2. Run: /project-init for full setup
  3. Ready to start development!
```

## Detection Methods

**Tech Stack Detection:**
- package.json → Node.js, framework, dependencies
- requirements.txt / pyproject.toml → Python packages
- pom.xml / build.gradle → Java build tool
- Cargo.toml → Rust
- go.mod → Go modules
- Gemfile → Ruby gems
- composer.json → PHP packages

**Framework Detection:**
- React → import React, jsx/tsx files
- Vue → .vue files, vue.config.js
- Angular → angular.json
- Express → app.use(), express imports
- Django → manage.py, settings.py
- Spring Boot → @SpringBootApplication

**Architecture Patterns:**
- MVC → models/, views/, controllers/
- Layered → layers clearly separated
- Microservices → multiple service directories
- Monorepo → packages/, apps/

## Token Savings

**Traditional Exploration:**
```
Read 50 files to understand project
Average 700 tokens per file
Total: ~35,000 tokens
Time: 15-20 minutes
```

**With /analyze-project:**
```
Focused analysis of key indicators
Smart file sampling
Total: ~5,500 tokens
Time: 2-3 minutes
Savings: 84% tokens, 80% time
```

## Use Cases

### New Project Onboarding

```
Day 1 on new project:

/analyze-project

[Get comprehensive overview in minutes]
[Understand tech stack, patterns, conventions]
[Ready to contribute immediately]

Instead of: Days of exploration
```

### Before Major Work

```
Planning new feature:

/analyze-project src/auth

[Understand authentication architecture]
[See existing patterns]
[Match new code to conventions]

Prevents: Inconsistent implementation
```

### Code Review Preparation

```
Reviewing unfamiliar codebase:

/analyze-project

[Understand project structure]
[Know what to look for]
[Spot deviations from patterns]

Better reviews with context
```

### Architecture Documentation

```
Need to document architecture:

/analyze-project

[Auto-generated architecture overview]
[Can be added to docs with minimal editing]

Saves: Hours of manual documentation
```

## Depth Levels

**Quick (default):**
- Top-level structure
- Main tech stack
- Key patterns
- ~5K tokens

**Medium (with subdirectory):**
```
/analyze-project src/services
```
- Focused on specific area
- More detailed patterns
- ~3K tokens

**Deep (multiple calls):**
```
/analyze-project src/
/analyze-project tests/
/analyze-project config/
```
- Comprehensive understanding
- Each area in detail
- ~15K total (vs 50K+ manual)

## What Gets Analyzed

**Automatically Detected:**
- ✅ Directory structure
- ✅ File naming patterns
- ✅ Package/dependency files
- ✅ Configuration files
- ✅ Framework indicators
- ✅ Test setup
- ✅ Build configuration
- ✅ Documentation files

**Inferred:**
- ✅ Architecture patterns
- ✅ Code organization approach
- ✅ Naming conventions
- ✅ Testing strategy
- ✅ Development workflow

**NOT Analyzed:**
- ❌ Detailed code logic (use Read for that)
- ❌ Performance profiling
- ❌ Security vulnerabilities (use /security-audit)
- ❌ Test coverage details

## Integration with Setup

**Workflow:**
```
1. /analyze-project
   → Understand what you're working with

2. /project-init
   → Configure tool paths and commands
   → Saves findings to CLAUDE.md

3. Start development
   → With full context and configuration
```

## Related Commands

- `/project-init` - Configure project after analysis
- `/configure-tool` - Set up tool paths
- `/setup-project-context` - Interactive CLAUDE.md creation

## Notes

- Analysis is read-only (no files modified)
- Works with any programming language
- Handles monorepos and microservices
- Updates recommendations as project evolves
- Can be re-run to detect changes
- Useful for both new and existing projects
