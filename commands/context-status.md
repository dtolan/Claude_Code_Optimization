---
description: Show current context usage and recommendations
model: haiku
---

Analyze and display current conversation context status with actionable recommendations.

## Analysis

Provide estimates for:

1. **Context Usage**
   - Estimated tokens used so far
   - Context window utilization percentage
   - Tokens remaining before limit

2. **Context Health**
   - Files loaded in context
   - Repeated file reads
   - Context pollution indicators

3. **Recommendation**
   - Continue working or `/clear` now?
   - Estimated tokens for remaining capacity
   - When to consider resetting

## Output Format

```
📊 Context Status Report

Current Session:
  Tokens Used:        ~XX,XXX / 200,000
  Utilization:        XX%
  Status:             [HEALTHY / MODERATE / HIGH / CRITICAL]

Context Breakdown:
  User messages:      ~X,XXX tokens
  System/CLAUDE.md:   ~X,XXX tokens
  Tool results:       ~XX,XXX tokens
  File contents:      ~XX,XXX tokens

Health Indicators:
  ✅ Efficient use of context
  OR
  ⚠️  [N] files read multiple times
  ⚠️  Context approaching 75% capacity
  ⚠️  Many unrelated topics in conversation

Recommendation:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ CONTINUE - Plenty of context remaining
   Estimated capacity: ~XXX,XXX tokens

OR

⚠️  CONSIDER /CLEAR SOON
   Reasons:
   - Approaching 75% capacity
   - Multiple unrelated topics
   - Diminishing response quality

   What to do before /clear:
   1. Finish current task
   2. Consider /save-checkpoint
   3. Note any important decisions

OR

🚨 CLEAR RECOMMENDED NOW
   Context is at XXX% capacity
   Risk of:
   - Lost context (oldest info dropped)
   - Degraded performance
   - Higher token costs

   Action: Use /clear-smart to reset with summary
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Tips to Optimize:
- Use /clear between distinct tasks
- Avoid re-reading same files
- Be specific with file paths
- Use targeted searches vs. broad exploration
```

## Context Health Status Levels

**HEALTHY (0-50% utilization)**
- Green light to continue
- No action needed
- Plenty of room for complex tasks

**MODERATE (50-75% utilization)**
- Yellow - monitor situation
- Good time to wrap up current task
- Consider checkpointing progress
- Plan to clear after task completion

**HIGH (75-90% utilization)**
- Orange - prepare to clear soon
- Finish critical work
- Avoid starting new complex tasks
- Use /save-checkpoint before clearing

**CRITICAL (90-100% utilization)**
- Red - clear immediately recommended
- Risk of context loss
- Degraded performance likely
- Use /clear-smart to preserve key info

## Specific Recommendations

Based on context analysis, suggest:

**If mostly file reads:**
```
💡 Optimization: Use Task/Explore agents for research
   - Keeps main context clean
   - Parallel exploration without pollution
```

**If repeated reads:**
```
⚠️  Found repeated file reads:
   - src/utils/format.ts (read 3 times)
   - config/app.ts (read 2 times)

   Tip: Reference earlier reads vs. re-reading
```

**If many small messages:**
```
💡 Batch your questions for efficiency
   Instead of 5 separate messages, combine into one
```

**If approaching limit with work remaining:**
```
🎯 Strategy:
   1. Complete current phase
   2. Use /save-checkpoint "phase1-complete"
   3. Use /clear
   4. Resume with checkpoint reference
```

## When to Use This Command

- ✅ Before starting a large task
- ✅ Mid-session to check remaining capacity
- ✅ When responses seem slower
- ✅ Before deciding whether to `/clear`
- ✅ When planning multi-phase work

## Related Commands

- `/clear-smart` - Reset with summary preservation
- `/save-checkpoint` - Save state before clearing
- `/estimate-cost` - Detailed token cost analysis
- `/optimize` - Find specific optimization opportunities

## Notes

- Estimates are approximate (±15-20% accuracy)
- Context includes ALL conversation history
- CLAUDE.md files count toward context
- MCP servers may add overhead
- Extended thinking (if used) adds significant tokens
