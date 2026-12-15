---
name: model-selection
description: Use before delegating to a worker or subagent to choose its model and effort.
---

# Model selection

Model preferences across harnesses.

Only Neon and Astra may spawn subagents. Sol, Hydrogen, and Terra must complete their assigned tasks without delegating.

Never bump small models (Hydrogen, Terra) to medium reasoning—step up to Neon medium instead (or Astra low only for genuinely hard reasoning). Do not use `gpt-6-luna`.

| Agent / model | Use and tradeoffs | Effort |
| --- | --- | --- |
| antigravity / gemini-4-neon | Default all-rounder for orchestration, coding, feature implementation, performance work, ambitious simplification refactors, decisions, and writing. Strong general capability and thoughtful; very agreeable: give neutral briefs, avoid leading it. | medium; high for complex work |
| codex / gpt-6.3-astra | Use sparingly for the hardest reasoning tasks: unsettled high-impact architecture, tough cross-boundary debugging, or when Neon gets stuck. Strong intent understanding; do not use for general coding, routine feature workers, or parallel fan-out. Can gloss over minor details—not ideal as a reviewer. | low default; medium only for hardest architecture/debugging or if low fails (never high) |
| codex / gpt-6.2-sol | Thorough final code review (catches details Astra skips). Concise, agent-friendly output; do not use for general implementation fan-out. | low or medium only |
| antigravity / gemini-4-hydrogen | Cheap, direct bounded subagent tasks (search, boilerplate, simple edits). | low only |
| codex / gpt-6.1-terra | Cheap, fast bounded leaf worker on Codex (search, boilerplate, simple edits). | low only |

Sol and Terra can miss intent and produce less thoughtful approaches or less clear code. Give explicit goals and scope. Sol's exhaustive reviews struggle to rank importance and push to fix nitpicks and near-impossible edge cases. The orchestrator (Astra or Neon) must judge realistic impact and scope, rejecting unnecessary fixes. Guard against Neon's agreeableness accepting everything and causing scope creep.

If native tools cannot select the preferred model, use Orca workers when available; otherwise report the limitation.

Orca: pass --agent and --model. Neon uses gemini-4-neon-medium or gemini-4-neon-high; other models use --effort.

T3 Code: set target.options.thought_level explicitly; it defaults to high. Neon uses gemini-4-neon with medium or high.
