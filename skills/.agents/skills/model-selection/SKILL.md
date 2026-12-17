---
name: model-selection
description: Use before delegating to a worker or subagent to choose its model and effort.
---

# Model selection

Prefer Orca workers or T3 Code over native subagent tools whenever available so model and effort are explicit; report if a fallback cannot select them. Do not escalate subagents to larger models on failure—if a subagent fails, the orchestrator should diagnose, tighten the spec, and spawn a fresh `gpt-6-luna` worker (or handle it directly).

| Agent / model | Role, limits & tradeoffs | Effort |
| --- | --- | --- |
| `antigravity / gemini-4-neon` | Default all-rounder (orchestration, coding, features, perf, ambitious simplification refactors, decisions, writing, and high-impact reviews alongside Sol). May delegate; split work so leaf models succeed, and resolve only non-trivial/failing cases directly. Do not fan out for leaf work. Very agreeable—use neutral briefs and guard against scope creep. | `low` (`gemini-4-neon-low`) for simple non-leaf work; `medium` (`gemini-4-neon-medium`) default; `high` (`gemini-4-neon-high`) for complex work |
| `codex / gpt-6.3-astra` | Hardest reasoning only (unsettled high-impact architecture, tough cross-boundary debugging, or Neon stuck). May delegate. Glosses over minor details—avoid for reviews, routine coding, or leaf fan-outs. | `low` default; `medium` for hardest cases (never `high`) |
| `codex / gpt-6-luna` | Sole execution/leaf subagent (search, boilerplate, scoped edits, parallel fan-outs, mechanical refactors). No delegation. Orchestrator owns decisions and gives explicit, well-scoped instructions. | `medium` |
| `antigravity / gemini-4-hydrogen` / `codex / gpt-6.1-terra` | Standard code review subagents only (not for implementation fan-outs). No delegation. Give explicit review scope and diff focus. | `medium` |
| `codex / gpt-6.2-sol` | High-impact code review (alongside Neon; catches subtle details); concise output. No delegation, no implementation fan-outs. Give explicit review scope, and have the orchestrator judge impact and reject low-value fixes. | `low` or `medium` |

**GPT models:** tend to take undesired shortcuts and over-compress code for token efficiency, hurting readability—orchestrators and reviewers should watch for this and push back on clever or overly terse code.

- **Orca:** pass `--agent`, `--model`, and `--effort` (Neon encodes effort in `--model`).
- **T3 Code:** set `target.options.thought_level` explicitly (defaults to `high`); Neon uses `gemini-4-neon` with `low`, `medium`, or `high`.
