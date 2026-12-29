# Safe Recovery & Hotfix Guide

When a bug appears after committing or merging, recover deliberately without rewriting shared history.

## 1. Find the Exact Commit

```bash
git log --oneline -n 15
```

Identify the commit hash that introduced the issue.

## 2. Revert a Normal Commit

Creates a new commit that cleanly undoes the target commit while preserving history:

```bash
git switch -c fix/revert-<short-hash>
git revert <commit-hash>
```

Test the fix, then push and open a PR as usual.

## 3. Revert a Merge Commit

If the problem was introduced by a merged PR (a merge commit with two parents), pass `-m 1` to keep the `main` branch line:

```bash
git switch -c fix/revert-merge-<short-hash>
git revert -m 1 <merge-commit-hash>
```

## 4. Handling a Hotfix on `main`

1. Branch straight from the latest `main`:
   ```bash
   git switch main
   git pull origin main
   git switch -c fix/<short-description>
   ```
2. Apply the minimal fix and commit with a clear message (`fix: ...`).
3. Push, open a PR, verify the diff and tests, and merge after confirmation.

## What to Avoid on Shared Branches

- Never run `git reset --hard` on commits that have already been pushed.
- Never run `git push --force` on `main` or `master`.
- If you hit merge conflicts during `git revert`, resolve each conflicted file carefully, stage with `git add <file>`, and finish with `git revert --continue` (or abort cleanly with `git revert --abort`).
