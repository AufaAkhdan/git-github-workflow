---
name: git-github-workflow
description: >-
  Guides the 5-step Git and GitHub workflow: Branch, small descriptive Commits,
  Push, Pull Request review, and verified Merge to main, plus clean git revert
  recovery when a bug appears. Use whenever starting a new feature/fix,
  committing changes, opening a PR, merging to main, or rolling back a broken commit.
---

# Git & GitHub 5-Step Workflow

> **Prinsip Utama:** "Kerja di jalur sendiri, simpan sedikit-sedikit, gabung setelah dicek."

## Pra-cek

Pastikan sedang berada di dalam repositori Git sebelum menjalankan alur ini:

```powershell
git rev-parse --is-inside-work-tree
git status -sb
git branch --show-current
git remote -v
```

Jika folder bukan repositori Git, berhenti dan tanyakan apakah user ingin menjalankan `git init` terlebih dahulu. Jika sedang berada di `main`/`master` dan belum memiliki branch fitur, jalankan **Langkah 1** sebelum membuat commit.

## Langkah 1 — Branch

Buat jalur/cabang baru agar versi utama (`main`) tetap aman dan tidak tersentuh:

```powershell
git switch -c fitur/<nama-fitur>
```

Contoh:

```powershell
git switch -c fitur/mode-gelap
```

Gunakan prefix yang sesuai dengan jenis pekerjaan:
- `fitur/` — fitur baru
- `fix/` — perbaikan bug
- `refactor/` — perapihan struktur kode tanpa mengubah perilaku
- `docs/` — dokumentasi
- `chore/` — konfigurasi atau pemeliharaan rutin

**Verifikasi:** Pastikan `git branch --show-current` menampilkan branch baru (bukan `main`/`master`).

## Langkah 2 — Commit

Stage perubahan secara terfokus per unit kerja kecil, lalu simpan dengan pesan yang jelas dan spesifik:

```powershell
git add <file-terkait>
git commit -m "Tambah tombol mode gelap"
```

Lanjutkan perubahan kecil berikutnya di commit terpisah:

```powershell
git add <file-terkait-berikutnya>
git commit -m "Simpan pilihan mode"
```

**Anti-pola pesan commit yang dilarang:**
- `update`
- `fix lagi`
- `coba lagi`
- `commit 1`, `commit 2`
- `commit terakhir, janji`
- `wip`

**Verifikasi:** Jalankan `git log -n 5 --oneline` dan pastikan tiap pesan menjelaskan apa yang berubah.

## Langkah 3 — Push

Kirim branch fitur beserta seluruh commit-nya ke repositori GitHub agar tidak hanya tersimpan di komputer lokal:

```powershell
git push -u origin <nama-branch>
```

Contoh:

```powershell
git push -u origin fitur/mode-gelap
```

Jangan pernah melakukan `git push --force` ke `main`.

**Verifikasi:** Jalankan `git status -sb` dan pastikan tracking branch `origin/<nama-branch>` terpasang tanpa commit lokal yang belum terkirim.

## Langkah 4 — Pull Request (PR)

Tinjau dulu ringkasan dan diff perubahan sebelum membuka PR:

```powershell
git diff main...HEAD --stat
git diff main...HEAD
```

Jika GitHub CLI (`gh`) tersedia dan sudah login, buat PR:

```powershell
gh pr create --base main --head <nama-branch> --title "<Judul PR>" --body "<Ringkasan perubahan & hasil tes>"
```

Jika `gh` belum login atau tidak tersedia, berikan tautan atau langkah manual kepada user untuk membuka PR dari `<nama-branch>` ke `main` di halaman GitHub repositori tersebut.

Tinjau isi PR sebelum digabungkan:

```powershell
gh pr view
gh pr diff
```

## Langkah 5 — Merge

1. Pastikan build, tes, atau verifikasi utama sudah lulus di branch fitur.
2. **Minta konfirmasi user** sebelum melakukan merge ke `main`, kecuali user sudah secara eksplisit meminta langsung di-merge.
3. Gabungkan PR dan hapus branch yang sudah selesai:

```powershell
gh pr merge <nomor-pr> --merge --delete-branch
```

4. Sinkronkan branch utama di lokal:

```powershell
git switch main
git pull origin main
```

**Verifikasi:** Jalankan `git log -n 5 --oneline` di `main` untuk memastikan commit merge sudah masuk.

## Pemulihan Jika Muncul Error (Revert)

Jika setelah merge ditemukan bug baru, jangan menebak-nebak atau memakai `git reset --hard` pada riwayat yang sudah di-push.

1. Cari commit penyebab bug:

```powershell
git log --oneline -n 10
```

2. Batalkan commit spesifik secara aman (membuat commit pembatal baru):

```powershell
git revert <commit-hash>
```

3. Jalankan build/tes untuk memastikan aplikasi kembali normal, lalu push perubahan revert melalui alur branch/PR atau sesuai instruksi user.

## Catatan Lingkungan Windows (PowerShell 5.1)

Di Windows PowerShell 5.1, jangan gabungkan perintah dengan `&&`. Jalankan perintah satu per satu, atau pisahkan dengan `;` dan periksa `$LASTEXITCODE`.
