# Git & GitHub 5-Step Workflow

Plugin & Agent Skill yang memastikan AI selalu mengikuti alur kerja Git & GitHub 5 langkah yang rapi di setiap repositori Git:

> **"Kerja di jalur sendiri, simpan sedikit-sedikit, gabung setelah dicek."**

1. **Branch** — Buat cabang baru (`git switch -c fitur/...`) agar `main` tetap aman.
2. **Commit** — Simpan perubahan kecil secara bertahap dengan pesan deskriptif.
3. **Push** — Kirim branch ke GitHub (`git push -u origin ...`).
4. **Pull Request (PR)** — Buka PR dan cek diff sebelum digabungkan.
5. **Merge** — Gabungkan ke `main` setelah dicek dan dites aman (dengan konfirmasi user).

Dilengkapi panduan pemulihan aman menggunakan `git revert <hash>` jika suatu saat muncul bug.

## Struktur Repositori

- `plugin.json` — Manifest plugin Antigravity.
- `rules/AGENTS.md` — Aturan selalu aktif (*always-on*) selama plugin diaktifkan.
- `skills/git-github-workflow/SKILL.md` — Panduan prosedural lengkap beserta template perintah dan langkah verifikasi.

## Cara Pasang di Berbagai AI

### Antigravity

Clone repositori ini ke folder plugin global Antigravity:

- **macOS / Linux:**
  ```bash
  git clone https://github.com/AufaAkhdan/git-github-workflow.git ~/.gemini/config/plugins/git-github-workflow
  ```
- **Windows (PowerShell):**
  ```powershell
  git clone https://github.com/AufaAkhdan/git-github-workflow.git "$env:USERPROFILE\.gemini\config\plugins\git-github-workflow"
  ```

Setelah itu, kelola aktif/nonaktif plugin melalui halaman **Customizations** di Antigravity.

### Claude Code / Codex / Cursor / Agent Skills CLI

Pasang skill langsung dengan Agent Skills CLI:

```bash
npx skills add AufaAkhdan/git-github-workflow
```

Atau secara manual, salin:
- folder `skills/git-github-workflow/` ke direktori skills AI yang dipakai (misalnya `~/.claude/skills/`, `~/.codex/skills/`, atau `.agents/skills/` di proyek), dan
- isi `rules/AGENTS.md` ke file instruksi/rules agent (misalnya `AGENTS.md`, `CLAUDE.md`, atau `GEMINI.md`).
