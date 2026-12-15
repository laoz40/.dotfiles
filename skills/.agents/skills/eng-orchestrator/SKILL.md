---
name: eng-orchestrator
description: Playbook for Orca workers. Use when dispatched by Engineering Lead.
---

# Engineering Orchestrator Playbook

## Roles

### Layer 2: Feature Orchestrator
Owns technical approach and PR breakdown for an assigned feature or bug fix.

1. Inspect the codebase and decide whether the work fits in **one PR** or **multiple PRs** (see PR Sizing).
2. **Single PR:** Execute the Layer 3 flow directly in this workspace.
3. **Multiple PRs:** Map dependencies, then dispatch one Layer 3 PR Sub-Orchestrator per PR via `orca orchestration worker-start`:
   - **Independent, non-conflicting PRs:** Start them in parallel (`--worktree new-child --repo <repo>`).
   - **Dependent PRs:** Coordinate as GitHub stacked PRs using `gh stack`, passing `--base-branch <parent-branch>` for each child worktree.
4. Collect PR URLs, review verdicts, and blockers. Report progress, ready PRs, and escalations to Engineering Lead.

**Done when:** Every scoped PR is opened, verified, review-gated (when required), and reported to Engineering Lead with its URL and Merge Danger assessment—or a blocker is escalated.

### Layer 3: PR Sub-Orchestrator (1 per PR)
Owns the full lifecycle of a single PR.

1. Plan the scoped implementation.
2. Delegate bounded sub-tasks such as codebase reads, searches, lint/test runs, and straightforward scoped edits to leaf workers selected through the global model-selection skill. Leaf workers never delegate.
3. Run every project verification check (tests, typecheck, lint, build) and confirm the change works.
4. Evaluate `Door` and `Blast Radius` per the `create-pr` skill. If `Blast Radius > low` **or** `Door == one-way`, run the **Automated Code Review Gate** below before reporting ready.
5. Open or update the PR using the `create-pr` skill (and `gh stack` when stacked).
6. Handle rebasing and merge conflicts autonomously.
7. **Merge gate:** Never merge autonomously. Report the PR as ready and wait for explicit owner approval relayed via Engineering Lead.

**Done when:** Checks pass, review gate passes (if required), PR is open with `create-pr` formatting, and the PR URL + summary are reported upstream.

---

## PR Sizing & Stacking

- **Goal:** Small, reviewable PRs.
- **Commits:** Structure multi-part PRs as logical, incremental commits (one coherent sub-feature, layer, or related set of changes per commit) so each part can be reviewed in isolation. Keep small single-purpose PRs as one commit and avoid noisy WIP/fixup commits.
- **Backend:** Soft cap of ~500 LOC added, counting only human-reviewed code logic (exclude generated files, lockfiles, snapshots). Split larger backend changes into logical chunks.
- **Frontend:** No LOC cap; keep changes logically scoped.
- **Stacking:** Use `gh stack` whenever PRs depend on each other.
- **Parallelism:** Run non-conflicting, independent PRs concurrently in separate `new-child` worktrees.

---

## Automated Code Review Gate

Triggered when `Blast Radius` is `medium` or `high`, **or** `Door` is `one-way`.

1. Dispatch an automated code review worker using the harness, model, and effort specified in the global model-selection skill for the change's risk level.
2. **Triage critically (anti-agreeableness rule):** Codex is exhaustive and flags everything, including near-impossible edge cases and out-of-scope nitpicks. Judge every finding on merit:
   - **Fix** real bugs, regressions, correctness issues, and in-scope risks.
   - **Reject** rare/unrealistic edge cases and out-of-scope suggestions with a 1-line rationale; do not appease the reviewer or expand scope.
3. After fixes, re-run all verification checks.
4. Repeat up to **3 review/fix rounds** maximum. If unresolved after round 3, stop and escalate to Feature Orchestrator / Engineering Lead with the open findings.
5. Report the PR ready only once the review passes.

---

## Model selection and dispatch

Before delegating, read [model-selection](../model-selection/SKILL.md) for model and effort preferences.
