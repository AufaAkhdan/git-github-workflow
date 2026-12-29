# Pull Request Template & Review Checklist

Use this template when opening a Pull Request via `gh pr create` or on GitHub.

## PR Description Template

```markdown
## Summary
- Briefly describe what changed and why.

## Changes
- `path/to/file`: short explanation of the change.

## Verification
- [ ] Built / compiled cleanly (or N/A for docs-only changes)
- [ ] Tests or manual checks passed
- [ ] Diff reviewed (`git diff main...HEAD`)

## Notes / Rollback Plan
- Mention any follow-ups, breaking changes, or how to revert cleanly if needed.
```

## Pre-Merge Review Checklist

Before merging into `main`:
1. Confirm the PR targets the intended base branch (usually `main`).
2. Inspect `git diff main...HEAD --stat` to verify no stray, generated, or sensitive files (`.env`, tokens, keys) are included.
3. Verify every commit message is clear and descriptive.
4. Confirm CI checks (if configured) are green and relevant tests pass.
5. Get explicit user approval before running `gh pr merge` into `main`.
