# color-cheat-sheet

![Color Cheat Sheet: UI color rules + WCAG 2.2 checks](assets/social-preview/color-cheat-sheet-social-preview.png)

Skill untuk Claude yang memberi Claude daftar periksa warna saat membuat dan mengulas palet, warna brand, dan antarmuka. Isinya gabungan aturan desain praktis dengan pemeriksaan kontras dan aksesibilitas WCAG 2.2.

English: [README.md](README.md)

## Isi skill

Saat diminta membuat atau mengulas warna, Claude bekerja dari aturan ini:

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

Saat mengulas desain, Claude melaporkan lulus, gagal, atau tidak berlaku untuk tiap aturan, menyebut rasio kontras yang terukur beserta kriteria WCAG-nya, dan menyatakan bila rasio tidak bisa diukur.

## Struktur repo

Lihat bagian "Repo layout" di [README.md](README.md). Isinya: `skills/color-cheat-sheet/SKILL.md` (skill), `docs/` (catatan WCAG dan brief thumbnail), `assets/social-preview/` (gambar thumbnail), serta `CHANGELOG.md` dan `LICENSE`.

## Instalasi

**Claude Code:**

```bash
git clone https://github.com/yusabdul/color-cheat-sheet.git
cp -r color-cheat-sheet/skills/color-cheat-sheet ~/.claude/skills/
```

Untuk satu proyek saja, salin ke `.claude/skills/` di dalam proyek itu.

**Aplikasi Claude (claude.ai):** zip folder `skills/color-cheat-sheet` sehingga `SKILL.md` ada di dalamnya, lalu unggah di pengaturan Skills. Apakah kamu bisa menambah skill tergantung paket dan pengaturan organisasimu.

## Contoh pemakaian

- "Buatkan palet warna untuk dashboard SaaS. Warna brand-nya biru #0071E3."
- "Ulas warna di layar ini dengan cheat sheet."
- "Apakah teks tombol ini lolos kontras?"
- "Buat versi dark mode dari palet ini."

## Penamaan

Nama skill tetap `color-cheat-sheet`. Aturannya mencakup palet brand dan antarmuka, jadi nama yang lebih sempit seperti `web-color-cheat-sheet` justru mengecilkan cakupannya. Cakupan UI, brand, dan palet sudah tertulis di deskripsi, yang dibaca Claude saat memutuskan memakai skill ini.

## Catatan akurasi

- WCAG 2.2 adalah rekomendasi W3C yang berlaku saat ini. WCAG 3.0 masih draf kerja dan isinya akan berubah, jadi skill tidak memakai WCAG 3.0 atau APCA untuk menentukan lulus atau gagal. Rincian di [docs/wcag-notes.md](docs/wcag-notes.md).
- Focus Appearance (2.4.13) berlevel AAA di WCAG 2.2 menurut dokumen Understanding W3C. Sebagian ringkasan pihak ketiga menulisnya AA.

## Gambar social preview

Thumbnail di bagian atas README ini adalah `assets/social-preview/color-cheat-sheet-social-preview.png` (1280 × 640 px). Unggah file yang sama lewat Settings repo, bagian Social preview, supaya tampil saat link dibagikan. Brief desain yang dipakai membuatnya ada di [docs/thumbnail-prompt.md](docs/thumbnail-prompt.md).

## Penulis

Yusuf Abdul Qohhar ([@yusabdul](https://github.com/yusabdul))

## Lisensi

MIT. Lihat [LICENSE](LICENSE).
