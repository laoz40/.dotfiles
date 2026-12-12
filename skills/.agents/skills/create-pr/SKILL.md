---
name: create-pr
description: Drafts clear pull request descriptions from repository changes. Use when asked to create a PR.
argument-hint: "Optional notes about what the PR description should emphasize"
---

# Create PR

## 1. Gather context

1. Confirm head branch (`git branch --show-current`), base branch, and whether a PR already exists. Ask for unknown details in one grouped question.
   - Standalone PR: repo default branch (`gh repo view --json defaultBranchRef --jq '.defaultBranchRef.name'`).
   - Stacked PR: check `git reflog show <branch>`, `git merge-base`, and `gh pr list --state open`; base on the parent branch if stacked, or ask if ambiguous.
2. Inspect the diff:
   - `git status --short`
   - `git log --oneline <base>..HEAD`
   - `git diff --numstat <base>...HEAD`
3. Read `.github/pull_request_template.md` (if present). Preserve its headings and order.

## 2. Verify

1. Rebase onto `<base>` if behind and resolve conflicts.
2. Discover repo checks from `AGENTS.md`, `CONTRIBUTING.md`, or `.github/workflows/*`. Run every check locally and fix failures before pushing.
3. For visual/UI diffs, follow [SCREENSHOTS.md](SCREENSHOTS.md) before creating or updating the PR.

## 3. Write the PR

- Write brief, plain prose in active voice: state concrete behavior using everyday verbs (add, fix, stop, drop, use) without buzzwords (enhance, leverage, streamline, ensure), filler, em dashes, or decorative emojis.
- Use short complete sentences, sentence-case headings, and skip bold labels that restate the bullet.

### Title

Conventional commit prefix (`feat:`, `fix:`, `refactor:`, etc.) followed by a plain outcome statement a colleague would say in standup (e.g. `fix: stop session expiry from logging users out mid-edit`).

### What

- Plain-language overview of what changed so a reviewer gets the big picture at a glance. Describe behavior and outcomes in user/domain terms, leaving function names, types, CSS classes, and file paths for the diff.
- Place all evidence directly here, immediately below the change it proves:
  - **UI changes**: Before/After screenshot table (or After-only for brand-new screens).
  - **Bug fixes**: Proof the fix works and prevents regression (repro check, test output).
  - **Performance/refactors**: Benchmark or before/after numbers.

### Why

- Plain-language explanation of the concrete problem and why this change is needed.

### Changes

Include when the PR template has a Changes section or no template exists. Group by major change, not by function list. Give each group a heading, a one-line plain overview, and its edited files with `(+insertions / -deletions)` from `git diff --numstat`:

```md
### <Major change>

One-line summary of the change.

- `path/to/file.ts` (+42 / -18)
- `path/to/other.tsx` (+15 / -3)
```

### Notes

Include any rollout/migration caveats (evidence belongs in What) and a Merge Danger section:

#### Merge Danger

- **Door:** `one-way` (destructive or hard to reverse) or `two-way` (cheap to roll back).
- **Blast Radius:** `low`, `medium`, or `high` — potential scope and ramifications of merge (e.g. layout shift, consumer breakages, mobile responsiveness).

```md
**Door:** <one-way or two-way>

<optional: description>

**Blast Radius:** <low | medium | high>

<optional: potential ramifications of merge>
```

## 4. Create or update

1. Check `gh auth status`.
2. Push the branch, then run `gh pr create` (or `gh pr edit` if a PR exists, preserving bot-managed sections).
3. Attach and verify screenshots per [SCREENSHOTS.md](SCREENSHOTS.md) and stop any dev server you started.
4. Return the PR URL.
