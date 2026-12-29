# Git & GitHub 5-Step Workflow

An **Agent Skill & Antigravity Plugin** that keeps your Git history clean, reviewable, and easy to roll back across AI coding agents (Antigravity, Claude Code, Codex, Cursor, GitHub Copilot, and more).

> **"Work on your own branch, commit in small steps, merge only after review."**

## The 5-Step Workflow

1. **Branch** — Work on a dedicated branch (`git switch -c feat/<name>`) so `main` stays safe.
2. **Commit** — Save small, atomic changes with clear Conventional Commits messages.
3. **Push** — Back up your branch to GitHub (`git push -u origin <branch>`).
4. **Pull Request (PR)** — Review the diff (`git diff main...HEAD` / `gh pr diff`) and open a PR using the included template.
5. **Merge** — Merge into `main` only after verification and user confirmation.

If a bug appears later, roll back cleanly with `git revert <hash>` instead of guessing or rewriting history.

## What's Inside

```text
git-github-workflow/
├── plugin.json                                    # Antigravity plugin manifest (v2.0.0)
├── rules/
│   └── AGENTS.md                                  # Always-on rule enforcing the 5-step flow
└── skills/
    └── git-github-workflow/
        ├── SKILL.md                               # Main Agent Skill (open SKILL.md format)
        ├── references/
        │   ├── commit-conventions.md              # Conventional Commits & atomic checklist
        │   ├── pull-request-template.md           # PR template & pre-merge checklist
        │   └── recovery-and-hotfix.md             # Safe git revert & hotfix workflows
        └── scripts/
            ├── check-git-state.sh                 # Read-only preflight check (macOS/Linux)
            └── check-git-state.ps1                # Read-only preflight check (Windows)
```

## Installation

### Antigravity

Clone directly into your global plugins folder:

- **macOS / Linux:**
  ```bash
  git clone https://github.com/AufaAkhdan/git-github-workflow.git ~/.gemini/config/plugins/git-github-workflow
  ```
- **Windows (PowerShell):**
  ```powershell
  git clone https://github.com/AufaAkhdan/git-github-workflow.git "$env:USERPROFILE\.gemini\config\plugins\git-github-workflow"
  ```

Manage it from **Customizations** in Antigravity.

### Claude Code / Codex / Cursor / Agent Skills CLI

```bash
npx skills add AufaAkhdan/git-github-workflow
```

Or copy `skills/git-github-workflow/` into your agent's skills directory (e.g., `~/.claude/skills/`, `~/.codex/skills/`, or `.agents/skills/` in your project) and append `rules/AGENTS.md` to your agent instruction file (`AGENTS.md`, `CLAUDE.md`, or `GEMINI.md`).

### Packaging for Skill Marketplaces (e.g., Agensi.io)

To upload as a standalone skill, zip or submit the `skills/git-github-workflow/` folder—it contains a valid `SKILL.md` frontmatter, reference docs, and read-only helper scripts with no external network calls.

## License

Free to use, modify, and share.
