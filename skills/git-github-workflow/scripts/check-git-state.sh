#!/usr/bin/env bash
set -euo pipefail

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "NOT_A_GIT_REPO: Current directory is not inside a Git repository."
  exit 1
fi

branch="$(git branch --show-current)"
if [[ -z "$branch" ]]; then
  branch="(detached HEAD)"
fi

echo "=== Branch ==="
echo "$branch"
if [[ "$branch" == "main" || "$branch" == "master" ]]; then
  echo "WARNING: Currently on '$branch'. Create a feature branch before committing."
fi

echo "=== Status ==="
git status -sb

echo "=== Remotes ==="
git remote -v || true

echo "=== Recent Commits ==="
git log -n 5 --oneline || true
