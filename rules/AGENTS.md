# Git & GitHub 5-Step Workflow Rule

When making code changes inside a Git repository (`git rev-parse --is-inside-work-tree` succeeds), follow these 5 steps in order:

1. **Branch**: Never commit new feature or fix work directly to `main`/`master`. Create and switch to a dedicated branch first using `git switch -c <prefix>/<short-name>` (e.g., `feat/dark-mode`, `fix/logout-button`, `refactor/nav`).
2. **Commit**: Save each small, logical change as a separate atomic commit with a clear Conventional Commits message (e.g., `feat: add dark mode toggle button`, `feat: persist theme preference`). Never use vague messages like `update`, `fix again`, `try again`, `commit 1`, `final commit`, or `wip`.
3. **Push**: Push the feature branch to the remote repository with `git push -u origin <branch-name>` so work is backed up online. Never force-push to `main`/`master`.
4. **Pull Request (PR)**: Review the diff (`git diff main...HEAD` or `gh pr diff`) and open a Pull Request from `<branch-name>` to `main` (use `gh pr create` when `gh` is available and authenticated; otherwise share the GitHub URL/steps to open the PR).
5. **Merge**: Merge into `main` only after checks/tests pass and the diff is reviewed. Ask the user for confirmation before merging into `main` unless they explicitly asked to merge immediately.

## Recovery on Error

If a bug appears after committing or merging, locate the exact commit with `git log --oneline` and undo it safely with `git revert <hash>` (or `git revert -m 1 <merge-hash>` for merge commits). Never use `git reset --hard` on pushed history.

## Full Procedural Guide

Activate the `git-github-workflow` skill for full templates, preflight scripts, Conventional Commits examples, PR checklists, and recovery guides.

## Note

Do not run Git commands in non-Git directories unless the user asks to initialize a new repository.
