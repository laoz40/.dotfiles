# PR UI evidence and GitHub images

## 1. Environment & cleanup

- Assume repo config (`.env`, `.env.local`, package scripts) is ready. Reuse an already-running dev server on the expected port, or start the app.
- Record any server/compose process you start and stop **only** what you started before finishing.
- If capture still fails after attempting, report the exact blocker (missing env var, URL, auth error) and fall back to execution-based evidence.

## 2. Viewport & theme defaults

- **Desktop (default):** `1280x720` (16:9, readable in GitHub PR tables).
- **Mobile-first apps / responsive changes:** `390x844` (standard phone viewport).
- **Color scheme:** `dark` by default (`--color-scheme dark`); use `light` (or both) only when the PR targets light mode or the app is light-only.
- Capture the viewport; use `--full-page` only when the change spans the full page height.

```sh
npx playwright screenshot --viewport-size="1280,720" --color-scheme dark --wait-for-timeout 3000 <url> out.png
```

## 3. Capture Before & After

1. Find URL, port, and auth from repo docs, scripts, or `e2e/`. Prefer existing test helpers or saved storage state (`--load-storage=...`) for protected routes.
2. Capture the actual changed UI state (open modal, hover, error state, etc.), not just a landing page.
3. **Modified existing UI:** Capture both **Before** and **After** using the same route, state, viewport, and theme:
   - Capture **After** on `HEAD`.
   - With a clean working tree, check out `<base>` (`git checkout --detach <base>`), capture **Before**, then return (`git checkout <branch>`). Use a temporary `git worktree` if switching in place is impractical.
   - If `<base>` cannot run (e.g. breaking schema or dependency change), state why Before was omitted in the PR rather than silently skipping it.
4. **Brand-new UI** (not on `<base>`): capture **After** only and label it as new.
5. **Inspect every saved PNG** with an image-viewing tool before attaching. Recapture loading screens, login walls, or wrong states.

Present Before/After pairs side-by-side inside `# What`:

```md
| Before | After |
| --- | --- |
| ![Before: ...](./tmp/evidence/before.png) | ![After: ...](./tmp/evidence/after.png) |
```

## 4. Attach to GitHub PR

1. Save images under a stable relative path (e.g. `./tmp/evidence/<name>.png`) and use that **exact** path string in both `body.md` and `--attach '<path>#Alt text'`.
2. Pass one `--attach` per image on `gh pr create`. When updating with `gh pr edit --attach`, replace the whole body in the same command so `gh` does not append duplicate embeds.
3. Verify the stored body immediately:

```sh
gh pr view --json body -q .body
```

4. Ship only when every image is a `https://github.com/user-attachments/assets/...` URL with no `./` paths or duplicate bottom embeds. Fix with `gh pr edit` if needed.
