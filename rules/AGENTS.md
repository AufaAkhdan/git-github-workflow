# Aturan Alur Kerja Git & GitHub (5 Langkah)

Saat mengerjakan perubahan kode di dalam repositori Git (`git rev-parse --is-inside-work-tree` berhasil), ikuti alur 5 langkah berikut secara berurutan:

1. **Branch**: Jangan langsung commit pekerjaan fitur atau perbaikan baru di branch utama (`main`/`master`). Buat dan pindah ke branch baru terlebih dahulu dengan `git switch -c <prefix>/<nama-fitur>` (contoh: `fitur/mode-gelap`, `fix/tombol-keluar`, `refactor/navigasi`) agar `main` tetap aman dan tidak tersentuh.
2. **Commit**: Simpan tiap perubahan kecil yang logis sebagai commit terpisah dengan pesan yang jelas dan deskriptif (contoh: `Tambah tombol mode gelap`, `Simpan pilihan mode`). Dilarang memakai pesan tidak jelas seperti `update`, `fix lagi`, `coba lagi`, `commit 1`, `commit 2`, `commit terakhir, janji`, atau `wip`.
3. **Push**: Kirim branch fitur beserta commit-nya ke remote GitHub dengan `git push -u origin <nama-branch>` agar kode tersimpan aman di repositori online. Jangan pernah melakukan force-push ke `main`.
4. **Pull Request (PR)**: Buka Pull Request dari `<nama-branch>` ke `main` (gunakan `gh pr create` jika `gh` tersedia dan terautentikasi; jika tidak, berikan panduan/tautan untuk membuka PR di GitHub). Cek dulu diff perubahan (`gh pr diff` atau `git diff main...HEAD`) sebelum digabungkan.
5. **Merge**: Gabungkan PR ke `main` hanya setelah perubahan dicek dan dites/diverifikasi aman. Minta konfirmasi user sebelum merge ke `main` kecuali user sudah secara eksplisit meminta langsung di-merge.

## Pemulihan Saat Error

Jika perubahan yang sudah masuk menimbulkan bug, cari commit spesifik lewat `git log --oneline` lalu batalkan dengan `git revert <hash>`. Jangan menebak-nebak dan jangan gunakan `git reset --hard` pada riwayat yang sudah di-push.

## Panduan Lengkap

Untuk template perintah lengkap, verifikasi tiap langkah, dan penanganan kasus khusus (termasuk PowerShell Windows), aktifkan skill `git-github-workflow`.

## Catatan

Jangan memaksakan perintah Git di folder yang bukan repositori Git kecuali user meminta inisialisasi repo baru.
