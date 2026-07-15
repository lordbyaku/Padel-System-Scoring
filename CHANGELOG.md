# Changelog — Maple Padel Scoring

## v1.1.2 — 15 Juli 2026

### Fitur Baru
- **Animated Background** — Gradient warna glassmorphism (ungu, biru, hijau, merah muda) bergerak pelan secara konstan menggunakan CSS `@keyframes` 20 detik. Memberikan kesan hidup dan dinamis.

### Backup
- `index_backup_v1.1.1.html` tersimpan.

---

## v1.1.1 — 15 Juli 2026

### Perubahan
- **Nama tim diperpanjang** — Maks karakter dari 15 → 50, tetap support word-wrap ke bawah.
- **3D Embos & Glow** — Skor poin, set, dan tie-break mendapat efek embos multi-layer + pendar glow cyan yang menyatu dengan gaya glassmorphism.

---

## v1.1.0 — 15 Juli 2026

### Fitur Baru
- **Mode Tie-Break** — Tombol toggle untuk mengaktifkan/mematikan mode tie-break sewaktu-waktu. Saat aktif, poin dihitung angka (1,2,3...), pertama ke 7 dan unggul 2 poin memenangkan tie-break (= 1 game).
- **Kolom Tie-Break (TB)** — Kolom baru di scoreboard yang muncul hanya saat mode tie-break aktif, menampilkan skor tie-break per tim.
- **Nama tim word-wrap** — Input nama tim sekarang menggunakan textarea yang mendukung wrap ke bawah (maks 15 karakter, Enter dinonaktifkan).

### Perubahan
- **Scoreboard 1 kolom set** — Tabel scoreboard hanya menampilkan 1 kolom "Set" (game set aktif) menggantikan 3 kolom set sebelumnya. Set yang sudah selesai ditandai dengan simbol maple leaf.
- **Toggle Golden Point & Tie-Break** — Kedua toggle sekarang disatukan dalam satu baris di bawah header.
- **Poin saat tie-break** — Kolom "Poin" menampilkan "–" saat tie-break aktif, digantikan oleh kolom "TB".
- **Status banner** — Menampilkan informasi tie-break berlangsung, termasuk skor saat ini dan apakah sudah mendekati match point.

### Bug Fix
- **Golden Point setelah AD** — Pengecekan deuce sekarang menggunakan `>= 3` (bukan `=== 3`). Sebelumnya, jika skor melewati AD lalu kembali ke 40-40 (internal 4-4), golden point tidak aktif karena deuce tidak terdeteksi.

### Perbaikan
- Input nama tidak lagi memicu Enter (mencegah reset tak terduga).
- Auto-resize textarea nama tim agar teks panjang terlihat dengan baik.

### Backup
- File `index_backup.html` tersimpan sebagai cadangan versi sebelumnya.

---

## v1.0.0 — Versi Awal

- Scoreboard 3 set, poin tenis (0/15/30/40/AD)
- Mode Golden Point (40-40 langsung menentukan)
- Server indicator (dot berwarna)
- Undo & Reset
- Log riwayat poin
- Export ke Excel
- Nama tim bisa diedit (maks 18 karakter)
- UI glassmorphism, responsive
