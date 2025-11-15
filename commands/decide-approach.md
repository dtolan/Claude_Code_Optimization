---
description: Technical decision analysis with tradeoffs
model: haiku
---

Analyze technical approach options with clear tradeoffs, recommendations, and reasoning.

## Purpose

When multiple valid approaches exist, this command helps evaluate options objectively with:
- Pros/cons for each approach
- Performance implications
- Maintenance costs
- Security considerations
- Clear recommendation with reasoning

## When to Use

**Use /decide-approach for:**
- Architecture decisions (monolith vs microservices)
- Library selection (which state manager, which ORM)
- Design pattern choices (HOC vs hooks, MVC vs layered)
- Technology stack decisions (SQL vs NoSQL)
- Implementation strategies (incremental vs big bang)

**Don't use for:**
- Decisions with only one reasonable option
- When project already has established patterns
- Trivial choices (naming variables, etc.)
- When user has already decided

## Process

### 1. Understand Decision Context

```
🤔 Technical Decision Analysis
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Decision Needed:
  "[USER_QUESTION]"

Context Analysis:
  📊 Project: [Detected from CLAUDE.md]
  🔧 Current Stack: [List technologies]
  👥 Team: [Size if known]
  📅 Timeline: [If mentioned]

Gathering relevant information...
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### 2. Identify Options

```
🎯 Identified Approaches
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Option 1: [Approach Name]
  Description: [1-2 sentence summary]
  Common in: [Where this is typically used]

Option 2: [Approach Name]
  Description: [1-2 sentence summary]
  Common in: [Where this is typically used]

Option 3: [Approach Name]
  Description: [1-2 sentence summary]
  Common in: [Where this is typically used]

[Additional options if relevant]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Are these the options you're considering? (Y/n/add)
```

### 3. Detailed Comparison

```
📊 Detailed Analysis
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

OPTION 1: Redux
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✅ Pros:
  + Predictable state updates (single store, immutable)
  + Excellent debugging (Redux DevTools, time travel)
  + Large ecosystem (middleware, extensions)
  + Well-documented patterns
  + Great for large teams (enforced structure)

❌ Cons:
  - Boilerplate heavy (~5-10 files per feature)
  - Learning curve for new developers
  - Overkill for small apps
  - Verbose action/reducer patterns
  - Bundle size (~50KB with toolkit)

Performance:
  ⚡ Fast: Optimized with selectors and memoization
  ⚠️  Watch: Can cause unnecessary re-renders if not careful

Maintenance:
  🔧 Medium: Clear patterns, but lots of files to maintain
  📚 Documentation: Excellent

Security:
  ✅ No specific concerns
  ⚠️  Sensitive data visible in DevTools (disable in prod)

Best For:
  - Large apps (10+ features)
  - Multiple developers
  - Complex state interactions
  - Need for time-travel debugging

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

OPTION 2: Zustand
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✅ Pros:
  + Minimal boilerplate (1 file per store)
  + Easy to learn (simple API)
  + Tiny bundle size (~1KB)
  + No context provider needed
  + Flexible (no enforced patterns)

❌ Cons:
  - Less structure (can become messy)
  - Smaller ecosystem
  - Limited DevTools (basic)
  - Less guidance for large apps
  - Team might create inconsistent patterns

Performance:
  ⚡⚡ Very fast: Minimal overhead, efficient updates
  ✅ No unnecessary re-renders

Maintenance:
  🔧 Low to Medium: Simple when organized well
  📚 Documentation: Good but less extensive

Security:
  ✅ No specific concerns

Best For:
  - Small to medium apps
  - Solo developers or small teams
  - Rapid prototyping
  - When bundle size matters

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

OPTION 3: React Context + useReducer
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✅ Pros:
  + Built into React (no dependencies)
  + Familiar patterns (if know Redux)
  + Full control over implementation
  + Zero bundle size cost

❌ Cons:
  - Context can cause performance issues
  - No DevTools
  - Have to build everything yourself
  - Re-renders all consumers when context changes
  - More code to maintain

Performance:
  ⚠️  Slower: Context re-renders can be problematic
  🔧 Requires manual optimization (memoization)

Maintenance:
  🔧 High: No standardization, custom solutions
  📚 Documentation: React docs only

Security:
  ✅ No specific concerns

Best For:
  - Very simple state needs
  - When avoiding dependencies is priority
  - Small apps with limited state

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### 4. Side-by-Side Comparison

```
📋 Quick Comparison
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Criteria          Redux    Zustand   Context
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Learning Curve    Hard     Easy      Medium
Boilerplate       High     Low       Medium
Bundle Size       50KB     1KB       0KB
Performance       Fast     Fastest   Slow
DevTools          Best     Basic     None
Scalability       High     Medium    Low
Team Structure    High     Low       None
Ecosystem         Large    Growing   N/A
Time to Setup     1 hour   15 min    30 min

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### 5. Contextual Recommendation

```
💡 Recommendation
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Based on your project context:
  - Team: Solo developer (detected from git)
  - Project Size: Medium (15 components, 8 features)
  - Timeline: Not specified
  - Current Stack: React 18, TypeScript

🏆 Recommended: Zustand

Reasoning:
  1. Right-sized for your app
     - Not too simple (Context would struggle)
     - Not overkill (Redux too heavy for 8 features)

  2. Matches your stack
     - Works great with TypeScript
     - React 18 compatible

  3. Developer experience
     - Solo dev doesn't need Redux structure
     - Fast iteration important

  4. Bundle size matters
     - Mobile users (detected in package.json)
     - 50KB savings vs Redux

  5. Future-proof
     - Can migrate to Redux later if app grows
     - Common migration path: Zustand → Redux

Migration Path:
  If app grows to 20+ features or team grows:
  - Switch to Redux Toolkit
  - Zustand stores map cleanly to Redux slices

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Alternative Scenarios:

If team grows to 5+:
  → Redux (team structure benefit)

If app stays very small:
  → Context (simplest, no deps)

If performance critical (60fps animations):
  → Zustand (fastest updates)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Questions or want to explore another option? (Y/n)
```

## Common Decisions

### State Management

```
/decide-approach for React state management

Options analyzed:
  - Redux / Redux Toolkit
  - Zustand
  - MobX
  - Recoil
  - Context + useReducer
  - Jotai

Factors considered:
  - App size
  - Team size
  - Performance needs
  - DevTools requirements
```

### Database Choice

```
/decide-approach for database selection

Options analyzed:
  - PostgreSQL
  - MySQL
  - MongoDB
  - SQLite
  - Firebase

Factors considered:
  - Data structure (relational vs document)
  - Query complexity
  - Scalability needs
  - Team expertise
  - Hosting constraints
```

### API Architecture

```
/decide-approach for API design

Options analyzed:
  - REST
  - GraphQL
  - tRPC
  - gRPC

Factors considered:
  - Client needs (mobile, web, internal)
  - Data fetching patterns
  - Type safety requirements
  - Team expertise
  - Performance requirements
```

### Testing Strategy

```
/decide-approach for testing approach

Options analyzed:
  - Jest + React Testing Library
  - Vitest + Testing Library
  - Cypress (E2E)
  - Playwright (E2E)

Factors considered:
  - Test type needs (unit, integration, E2E)
  - Speed requirements
  - CI/CD integration
  - Developer experience
```

## Advanced Features

### Custom Criteria

```
User: "We also care about accessibility support"

Updated analysis includes:
  - Accessibility support
  - Screen reader compatibility
  - Keyboard navigation
  - ARIA compliance

Re-ranking options with new criteria...
```

### Cost Analysis

```
If cloud services involved:

💰 Cost Comparison
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Option 1: PostgreSQL on AWS RDS
  Development: $0 (local)
  Production: ~$50-200/month
  Scaling: Moderate cost increase

Option 2: MongoDB Atlas
  Development: $0 (free tier)
  Production: $57/month (M10)
  Scaling: High cost increase

Option 3: Supabase
  Development: $0 (free tier)
  Production: $25/month
  Scaling: Low cost increase

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### Risk Assessment

```
⚠️  Risk Analysis
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Option 1: Microservices
  Technical Risk: High
    - Complex deployment
    - Network reliability
    - Distributed debugging

  Team Risk: High
    - Requires DevOps expertise
    - More moving parts

  Timeline Risk: High
    - 3-4x longer to build

Option 2: Modular Monolith
  Technical Risk: Low
    - Simple deployment
    - Standard debugging

  Team Risk: Low
    - Familiar patterns

  Timeline Risk: Low
    - Standard timeline

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Recommended: Start with Option 2, can split later
```

## Example Sessions

### Example 1: Library Selection

```
User: "Should I use Axios or Fetch for API calls?"

/decide-approach

Claude:
  🤔 Technical Decision Analysis

  Decision: HTTP Client Selection

  🎯 Identified Approaches:

  Option 1: Fetch (Native)
  Option 2: Axios (Library)
  Option 3: React Query + Fetch (Recommended combo)

  [Detailed analysis showing]

  💡 Recommendation: React Query + Fetch

  Reasoning:
    - Fetch is native (0KB)
    - React Query handles caching, retries, state
    - Modern pattern, great TypeScript support
    - Axios's benefits (interceptors, defaults) now built into RQ

  Implementation:
    Install: npm install @tanstack/react-query
    Setup: 10 minutes
    Migration: Easy from Fetch or Axios
```

### Example 2: Architecture Pattern

```
User: "Monolith or microservices for my app?"

/decide-approach

Claude:
  🤔 Technical Decision Analysis

  Context:
    - Team: 3 developers
    - App: E-commerce platform
    - Timeline: 6 months to MVP

  [Detailed analysis]

  💡 Recommendation: Modular Monolith

  Reasoning:
    - Team too small for microservices overhead
    - MVP timeline doesn't allow for distributed complexity
    - Can structure code for future splitting
    - Easier debugging during early development

  Path Forward:
    - Use clear module boundaries
    - Separate schemas (users, products, orders)
    - Document future split points
    - Re-evaluate at 10K users or 10+ developers
```

## Benefits

✅ **Objective Analysis**: No bias, just facts
✅ **Consider Context**: Your specific situation
✅ **Learn Tradeoffs**: Understand why not just what
✅ **Avoid Regret**: Make informed decisions
✅ **Save Time**: Don't research for hours
✅ **Future-Proof**: Understand migration paths

## Token Savings

**Without /decide-approach:**
```
Hours of research: 10,000-20,000 tokens
  - Read multiple articles
  - Compare options manually
  - Ask follow-up questions
  - Still might miss key factors

Then: Implement wrong choice → refactor later
Cost: 50,000+ tokens to rewrite
```

**With /decide-approach:**
```
Single command: 2,000-3,000 tokens
  - Comprehensive analysis
  - Contextual recommendation
  - All factors considered

Implement right choice: No refactoring needed

Savings: 90%+ reduction
```

## Related Commands

- `/plan-work` - After deciding, plan implementation
- `/analyze-project` - Understand current context first
- `/quick-diagnose` - When something's not working

## Notes

- Provides objective analysis, not opinions
- Considers your specific context
- Shows migration paths between options
- Updates recommendations as project evolves
- Can revisit decisions with new information
- Works for any technical decision
