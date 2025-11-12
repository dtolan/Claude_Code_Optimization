---
description: Analyze current conversation for token optimization opportunities
model: haiku
---

Analyze the current conversation for token efficiency and provide specific optimization recommendations.

## Analysis Areas

1. **Context Usage**
   - Current token count estimate
   - Context window utilization percentage
   - Unnecessary context loaded

2. **Tool Usage Patterns**
   - Files read multiple times
   - Broad searches that could be targeted
   - Sequential operations that could be parallel

3. **Conversation Efficiency**
   - Back-and-forth iterations that could be avoided
   - Over-explanation or verbose responses
   - Repeated questions or clarifications

4. **Model Selection**
   - Tasks where Haiku could replace Sonnet
   - Operations requiring Opus capabilities

## Provide Actionable Recommendations

For each issue found, provide:
- **Issue**: What's causing token waste
- **Impact**: Estimated token cost
- **Fix**: Specific action to optimize
- **Priority**: High/Medium/Low

## Example Output Format

```
🔍 Token Optimization Analysis

Current Status:
- Estimated tokens used: ~45,000
- Context utilization: ~60%
- Optimization potential: HIGH

Issues Found:

1. [HIGH] File Read Duplication
   - Impact: ~5,000 tokens
   - Issue: Read src/utils/format.ts three times
   - Fix: Reference earlier read or use /clear if context changed

2. [MEDIUM] Broad Search Pattern
   - Impact: ~3,000 tokens
   - Issue: Searched entire codebase for "login"
   - Fix: Use targeted search: src/auth/ only

3. [LOW] Model Mismatch
   - Impact: ~1,000 tokens
   - Issue: Used Sonnet for simple validation
   - Fix: Switch to Haiku for quick checks

Recommended Actions:
1. Use /clear to reset context (save ~20,000 tokens going forward)
2. Be more specific with file paths in next request
3. Batch remaining reads in parallel

Projected Savings: ~28,000 tokens (~$0.08)
```

## After Analysis

Suggest whether to:
- Continue current conversation
- Use `/clear` and restart with optimized approach
- Switch models for remaining work
- Adjust strategy for better efficiency

Be specific, actionable, and quantify savings where possible.
