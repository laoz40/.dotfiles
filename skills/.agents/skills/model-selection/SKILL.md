---
name: model-selection
description: Use before delegating to a worker or subagent to choose its model and effort.
---

# Model selection

Model preferences across harnesses. 

Only Neon and Sol may spawn subagents. Hydrogen and Terra must complete their assigned tasks without delegating.

| Agent / model | Use and tradeoffs | Effort |
| --- | --- | --- |
| antigravity / gemini-4-neon | Default for coding, orchestration, decisions, and writing. Thoughtful; higher usage than Hydrogen. Very agreeable: give neutral briefs, avoid leading it. | medium; high for complex work |
| antigravity / gemini-4-hydrogen | Cheaper, less capable. Direct, bounded subagent tasks. | low; medium when needed |
| codex / gpt-6.1-terra | Very cheap, fast, token efficient. Slightly less capable than Hydrogen; similar bounded tasks. | low; medium when needed |
| codex / gpt-6.1-sol | Token efficient, reliable with clear goals. Mechanical implementation and thorough review. | low or medium only |

OpenAI models can miss intent and produce less thoughtful approaches or less clear code. Give explicit goals and scope. Their exhaustive reviews struggle to rank importance and push to fix nitpicks and near-impossible edge cases. The orchestrator must judge realistic impact and scope, rejecting unnecessary fixes. Guard against Neon's agreeableness accepting everything and causing scope creep.

If native tools cannot select the preferred model, use Orca workers when available; otherwise report the limitation.

Orca: pass --agent and --model. Neon uses gemini-4-neon-medium or gemini-4-neon-high; other models use --effort.

T3 Code: set target.options.thought_level explicitly; it defaults to high. Neon uses gemini-4-neon with medium or high.
