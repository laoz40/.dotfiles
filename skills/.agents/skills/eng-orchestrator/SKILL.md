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
4. Evaluate `Door`, `Blast Radius`, and `Merge Risk` per the `create-pr` skill. If `Merge Risk` is `medium` or `high`, run the **Automated Code Review Gate** below before reporting ready.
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

Triggered when `Merge Risk` is `medium` or `high` (note: `Door == one-way` is always at least `medium`).

1. Run the `council` skill using the review tier from `model-selection` matching `Merge Risk` (`medium` = standard review, `high` = high-impact review).
2. Follow `council`'s review loop (triage findings on merit, re-run verification checks after fixes, max 3 rounds). If unresolved after round 3, stop and escalate to Feature Orchestrator / Engineering Lead with the open findings.
3. Report the PR ready only once the review passes.

---

## Model selection and dispatch

Before delegating, read [model-selection](../model-selection/SKILL.md) for model and effort preferences.
