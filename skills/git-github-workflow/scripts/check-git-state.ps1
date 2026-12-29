$ErrorActionPreference = "Stop"

git rev-parse --is-inside-work-tree *> $null
if ($LASTEXITCODE -ne 0) {
  Write-Output "NOT_A_GIT_REPO: Current directory is not inside a Git repository."
  exit 1
}

$branch = git branch --show-current
if ([string]::IsNullOrWhiteSpace($branch)) {
  $branch = "(detached HEAD)"
}

Write-Output "=== Branch ==="
Write-Output $branch
if ($branch -eq "main" -or $branch -eq "master") {
  Write-Output "WARNING: Currently on '$branch'. Create a feature branch before committing."
}

Write-Output "=== Status ==="
git status -sb

Write-Output "=== Remotes ==="
git remote -v

Write-Output "=== Recent Commits ==="
git log -n 5 --oneline
