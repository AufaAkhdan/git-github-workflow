# Commit Conventions & Atomic Commit Guide

Good commit messages make debugging, code review, and safe rollbacks (`git revert`) effortless.

## Format

Use **Conventional Commits** style:

```text
<type>: <concise imperative summary>
```

Optional scope:

```text
<type>(<scope>): <concise imperative summary>
```

### Common Types

| Type | When to Use | Example |
| :--- | :--- | :--- |
| `feat` | A new user-facing feature | `feat: add dark mode toggle button` |
| `fix` | A bug fix | `fix: prevent crash when menu list is empty` |
| `refactor` | Code restructuring without behavior change | `refactor: extract theme storage helper` |
| `docs` | Documentation only | `docs: add installation guide for Cursor` |
| `test` | Adding or updating tests | `test: cover theme persistence fallback` |
| `chore` | Tooling, config, or dependency maintenance | `chore: add .gitignore entries for macOS` |

## Good vs. Bad Examples

| Avoid | Prefer |
| :--- | :--- |
| `update` | `feat: add date range filter to dashboard` |
| `fix again` | `fix: align mobile navbar toggle icon` |
| `try again` | `fix: handle null response in user profile fetch` |
| `commit 1`, `commit 2` | `feat: add dark mode button`, `feat: persist theme preference` |
| `final commit, promise` | `docs: update README with PR workflow steps` |
| `wip` | Keep unfinished work unstaged or use a dedicated feature branch |

## Atomic Commit Checklist

Before running `git commit`, check:
1. Does this commit do **one** logical thing?
2. Can you summarize it in under ~72 characters without using "and" to glue unrelated tasks?
3. If reverted later with `git revert <hash>`, would it cleanly undo only this change?
4. Are unrelated formatting edits, debug logs, or secrets excluded?
