# color-cheat-sheet

![Color Cheat Sheet: UI color rules + WCAG 2.2 checks](assets/social-preview/color-cheat-sheet-social-preview.png)

Skill agen untuk membuat dan mengulas warna pada antarmuka, brand, dan palet. Isinya sepuluh aturan, dari pembagian palet 60-30-10 sampai rasio kontras WCAG 2.2, dan hasil ulasannya dilaporkan per aturan sebagai lulus, gagal, atau tidak berlaku.

Skill ini jalan di **Claude Code, Codex, Gemini Antigravity, dan Grok Build** (aplikasi terminal dan aplikasi desktop yang dulu bernama Cursor). Keempatnya memuat format `SKILL.md` yang sama.

English: [README.md](README.md)

## Sepuluh aturan

1. Satu warna brand, banyak warna netral.
2. 60% dominan, 30% sekunder, 10% aksen.
3. Buat skala, jangan mengarang shade baru.
4. Beri nama warna berdasarkan peran, bukan tampilan.
5. Satu warna untuk semua yang bisa diklik.
6. Kontras teks minimal 4.5:1 (3:1 untuk teks besar).
7. 3:1 untuk tombol, input, ikon, dan elemen grafik.
8. Fokus keyboard selalu terlihat.
9. Jangan hanya mengandalkan warna.
10. Nilai warna di dalam desain, bukan sebagai swatch.

## Cara agen memakainya

- **Membuat palet:** mulai dari satu warna brand dan warna netral, terapkan pembagian 60-30-10, buat skala 10 langkah, beri sedikit rona brand pada abu-abu, beri nama tiap warna berdasarkan peran, lalu uji pasangan warna teks dan kontrol dengan tabel WCAG.
- **Mengulas desain:** memeriksa aturan satu per satu dan menandai tiap aturan lulus, gagal, atau tidak berlaku, lengkap dengan elemen dan perbaikannya. Hasil kontras menyertakan rasio terukur dan kriterianya, misalnya "4.1:1, gagal 1.4.3". Kalau rasio tidak bisa diukur dari data yang ada, agen menyatakannya.

## Instalasi

```bash
git clone https://github.com/yusabdul/color-cheat-sheet.git
cd color-cheat-sheet

./scripts/install.sh all                      # level pengguna, keempat agen
./scripts/install.sh codex                    # satu agen: claude | codex | antigravity | grok
./scripts/install.sh all --project ~/my-app   # satu proyek, bukan folder pengguna
```

Restart agennya setelah itu. Di Windows, atau kalau kamu lebih suka menyalin manual, taruh folder `skills/color-cheat-sheet` di folder yang sesuai di bawah ini.

| Agen | Folder proyek | Folder pengguna |
|---|---|---|
| Claude Code | `.claude/skills/` | `~/.claude/skills/` |
| Codex | `.agents/skills/` | `~/.codex/skills/` |
| Gemini Antigravity | `.agents/skills/` | `~/.gemini/config/skills/` |
| Grok Build | `.agents/skills/` | `~/.grok/skills/` atau `~/.agents/skills/` |

`.agents/skills/` di dalam proyek dibaca oleh Codex, Antigravity, dan Grok Build, jadi satu salinan cukup untuk ketiganya. Claude Code butuh `.claude/skills/`. Rincian lengkap, sumber, dan perbedaan antar dokumentasi ada di [docs/platforms.md](docs/platforms.md).

Untuk aplikasi Claude di web, zip folder `skills/color-cheat-sheet` sehingga `SKILL.md` ada di dalamnya, lalu unggah di pengaturan Skills. Apakah kamu bisa menambah skill tergantung paket dan pengaturan organisasimu.

## Cara pakai

Agen memuat skill ini sendiri saat tugasnya menyangkut warna. Kamu juga bisa memanggilnya dengan nama: `/color-cheat-sheet` di Claude Code, Antigravity, dan Grok Build, atau `$color-cheat-sheet` di Codex.

Contoh prompt:

- "Buatkan palet warna untuk dashboard SaaS. Warna brand-nya biru #0071E3."
- "Ulas warna di layar ini dengan cheat sheet."
- "Apakah teks tombol ini lolos kontras?"
- "Buat versi dark mode dari palet ini."

## Penamaan

Nama skill tetap `color-cheat-sheet`. Aturannya mencakup palet brand dan antarmuka, jadi nama yang lebih sempit seperti `web-color-cheat-sheet` justru mengecilkan cakupannya. Deskripsinya menyebut pekerjaan UI, brand, dan palet, dan itulah yang dibaca tiap agen saat memutuskan memuat skill ini.

## Catatan akurasi

- WCAG 2.2 adalah rekomendasi W3C yang berlaku saat ini. WCAG 3.0 masih draf kerja dan isinya akan berubah, jadi skill tidak memakai WCAG 3.0 atau APCA untuk menentukan lulus atau gagal. Rincian di [docs/wcag-notes.md](docs/wcag-notes.md).
- Focus Appearance (2.4.13) berlevel AAA di WCAG 2.2 menurut dokumen Understanding W3C. Sebagian ringkasan pihak ketiga menulisnya AA.

## Struktur repo

Lihat bagian "Repo layout" di [README.md](README.md).

## Penulis

Yusuf Abdul Qohhar ([@yusabdul](https://github.com/yusabdul))

## Lisensi

MIT. Lihat [LICENSE](LICENSE).
