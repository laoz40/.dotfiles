---
name: model-selection
description: Use before delegating to a worker or subagent to choose its model and effort.
---

# Model selection

Prefer Orca workers or T3 Code over native subagent tools whenever available so model and effort are explicit; report if a fallback cannot select them. Never use `gpt-6-luna`.

| Agent / model | Role, limits & tradeoffs | Effort |
| --- | --- | --- |
| `antigravity / gemini-4-neon` | Default all-rounder (orchestration, coding, features, perf, ambitious simplification refactors, decisions, writing). May delegate; resolve only non-trivial/failing cases after leaf fan-outs. Do not fan out for leaf work. Very agreeable—use neutral briefs and guard against scope creep. | `low` (`gemini-4-neon-low`) when escalating from leaf models; `medium` (`gemini-4-neon-medium`) default; `high` (`gemini-4-neon-high`) for complex work |
| `codex / gpt-6.3-astra` | Hardest reasoning only (unsettled high-impact architecture, tough cross-boundary debugging, or Neon stuck). May delegate. Glosses over minor details—avoid for reviews, routine coding, or leaf fan-outs. | `low`; `medium` only if `low` fails or hardest cases (never `high`) |
| `codex / gpt-6.2-sol` | Thorough final code review (catches details Astra skips) and escalation from leaf models; concise output. No delegation, no implementation fan-outs. Can miss intent and over-flag nitpicks/edge cases—give explicit scope, and have the orchestrator judge impact and reject low-value fixes. | `low` or `medium` |
| `antigravity / gemini-4-hydrogen` / `codex / gpt-6.1-terra` | Bounded leaf workers (search, boilerplate, simple edits, parallel leaf fan-outs, and check-guided mechanical refactors). No delegation. Can miss intent—give explicit goals and scope. If `low` isn't enough, step up to Sol (`low`) or Neon `low` before Neon `medium` (or Astra `low` for genuinely hard reasoning). | `low` only (never `medium` or `high`) |

- **Orca:** pass `--agent`, `--model`, and `--effort` (Neon encodes effort in `--model`).
- **T3 Code:** set `target.options.thought_level` explicitly (defaults to `high`); Neon uses `gemini-4-neon` with `low`, `medium`, or `high`.
