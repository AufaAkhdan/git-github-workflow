---
name: git-github-workflow
description: >-
  Enforces a safe, repeatable 5-step Git and GitHub workflow: Branch, small
  atomic Commits, Push, Pull Request review, and verified Merge to main—plus
  clean `git revert` recovery when a bug slips through. Use whenever starting a
  new feature or bugfix, staging and committing changes, opening or reviewing a
  pull request, merging into main, or rolling back a broken commit.
---

# Git & GitHub 5-Step Workflow

> **Core Principle:** "Work on your own branch, commit in small steps, merge only after review."

Follow these five steps in order whenever making code changes inside a Git repository.

## Preflight Check

Confirm you are inside a Git repository and inspect its current state before editing or committing:

- **Unix / macOS / Git Bash:**
  `bash ./scripts/check-git-state.sh`
- **Windows (PowerShell):**
  `powershell -ExecutionPolicy Bypass -File .\scripts\check-git-state.ps1`
- **Or run directly:**
  ```bash
  git rev-parse --is-inside-work-tree
  git status -sb
  git branch --show-current
  git remote -v
  ```

If the directory is not a Git repository, stop and ask the user whether to run `git init`. If you are on `main` or `master` without a feature branch, complete **Step 1** before making any commits.

## Step 1 — Branch

Create a dedicated branch so `main` stays clean and deployable:

```bash
git switch -c feat/<short-name>
```

Use clear branch prefixes:
- `feat/` — new feature (e.g., `feat/dark-mode`)
- `fix/` — bug fix (e.g., `fix/logout-button`)
- `refactor/` — internal restructuring with no behavior change
- `docs/` — documentation only
- `chore/` — tooling, dependencies, or maintenance

**Verify:** `git branch --show-current` prints the new branch (not `main` or `master`).

## Step 2 — Commit

Stage only the files belonging to one logical change, then commit with a clear, descriptive message:

```bash
git add <related-files>
git commit -m "feat: add dark mode toggle button"
```

Commit the next logical unit separately:

```bash
git add <next-related-files>
git commit -m "feat: persist theme preference in local storage"
```

Avoid vague commit messages such as `update`, `fix again`, `try again`, `commit 1`, `final commit`, or `wip`.

For full Conventional Commits examples and an atomic commit checklist, read [references/commit-conventions.md](./references/commit-conventions.md).

**Verify:** `git log -n 5 --oneline` shows a readable, linear sequence of meaningful changes.

## Step 3 — Push

Upload your branch and commits to the remote repository so work is backed up online:

```bash
git push -u origin <branch-name>
```

Example:

```bash
git push -u origin feat/dark-mode
```

Never run `git push --force` on `main` or `master`.

**Verify:** `git status -sb` shows `<branch-name>...origin/<branch-name>` with no unpushed commits.

## Step 4 — Pull Request (PR)

Review your full diff before opening the PR:

```bash
git diff main...HEAD --stat
git diff main...HEAD
```

If GitHub CLI (`gh`) is installed and authenticated, open a PR using the checklist in [references/pull-request-template.md](./references/pull-request-template.md):

```bash
gh pr create --base main --head <branch-name> --title "<clear PR title>" --body "<summary, changes, and test results>"
```

If `gh` is unavailable or not signed in, provide the user with the branch comparison URL or clear steps to open the PR on GitHub manually.

Inspect the PR before merging:

```bash
gh pr view
gh pr diff
```

## Step 5 — Merge

1. Confirm relevant builds, linters, or tests pass on the feature branch.
2. **Ask the user for confirmation before merging into `main`**, unless they explicitly asked you to merge immediately.
3. Merge the PR and delete the finished branch:

```bash
gh pr merge <pr-number> --merge --delete-branch
```

4. Sync local `main`:

```bash
git switch main
git pull origin main
```

**Verify:** `git log -n 5 --oneline` on `main` shows the merge commit.

## Recovery When a Bug Appears

Do not guess or run `git reset --hard` on history that has already been pushed.

1. Identify the exact commit: `git log --oneline -n 10`
2. Revert it safely: `git revert <commit-hash>` (use `git revert -m 1 <merge-hash>` for merge commits)
3. Re-run tests and push the revert via a new branch/PR (or as directed by the user).

See [references/recovery-and-hotfix.md](./references/recovery-and-hotfix.md) for hotfix branches, merge conflicts, and reverting merged PRs.

## Shell Portability Notes

- **Windows PowerShell 5.1:** Do not chain commands with `&&` or `||`; run commands separately or join with `;` and check `$LASTEXITCODE`.
- **No external network actions without intent:** Do not push, open PRs, or delete remote branches unless they are part of the user's requested task.
