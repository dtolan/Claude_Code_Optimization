---
description: Estimate token usage and cost for current session
model: haiku
---

Analyze and estimate the token usage and cost for the current Claude Code session.

## Analysis

Provide estimates for:

1. **Input Tokens** (messages sent to Claude)
   - User messages
   - System prompts and CLAUDE.md
   - Tool results and context
   - MCP server overhead

2. **Output Tokens** (Claude's responses)
   - Text responses
   - Tool calls
   - Thinking tokens (if extended thinking used)

3. **Total Session Cost**
   - Current model pricing
   - Breakdown by model if multiple used

## Output Format

```
💰 Token Usage & Cost Estimate

Session Summary:
- Duration: [estimate based on conversation length]
- Model: [Sonnet/Opus/Haiku or mixed]
- Exchanges: [number of back-and-forth turns]

Token Breakdown:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Input Tokens:
  User messages:        ~XX,XXX tokens
  System/Memory:        ~XX,XXX tokens
  Tool results:         ~XX,XXX tokens
  ─────────────────────────────────────
  Total Input:          ~XX,XXX tokens

Output Tokens:
  Text responses:       ~XX,XXX tokens
  Tool calls:           ~XX,XXX tokens
  Thinking (if used):   ~XX,XXX tokens
  ─────────────────────────────────────
  Total Output:         ~XX,XXX tokens

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
TOTAL TOKENS:           ~XXX,XXX tokens
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Cost Estimate (Sonnet pricing):
  Input:  XX,XXX tokens × $3/1M   = $X.XX
  Output: XX,XXX tokens × $15/1M  = $X.XX
  ─────────────────────────────────────
  Total:                            $X.XX

Context Status:
  Used: ~XX% of available context
  Remaining: ~XXX,XXX tokens
  Status: [HEALTHY / APPROACHING LIMIT / CRITICAL]
```

## Additional Insights

Provide:

1. **Comparison**
   - Typical session cost
   - Your efficiency vs average

2. **Recommendations**
   - Should you `/clear` soon?
   - Is current model appropriate?
   - Any optimization opportunities?

3. **Projections**
   - If you continue at this rate
   - Estimated tokens for remaining work

## Context Status

Explain:
- How much context is being used
- When to consider `/clear`
- Impact of large CLAUDE.md files or MCP servers

## Pricing Reference

Include current pricing for reference:

```
Model Pricing (per 1M tokens):
- Haiku:  $1 input  / $5 output
- Sonnet: $3 input  / $15 output
- Opus:   $15 input / $75 output
```

## Notes

- These are estimates based on conversation analysis
- Actual costs may vary by ±20%
- Extended thinking adds significant cost if used
- Batch processing has 50% discount on output tokens
