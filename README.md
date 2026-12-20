# PustakaKu – Project Flutter Web

Project latihan berdasarkan soal UTS Pemrograman Web. Isi project mencakup:
- Model `Buku` dan `BukuService` dengan data dummy/asynchronous.
- Beranda, kartu statistik, kartu buku, dan tombol favorit.
- Daftar buku responsif (list pada layar < 600 px, grid pada layar >= 600 px).
- Form tambah buku dengan validasi.
- Routing `go_router`, halaman detail, dan halaman 404.

## Menjalankan project

Pastikan Flutter SDK dan Google Chrome sudah terpasang.

```bash
flutter pub get
flutter run -d chrome
```

## Catatan
- Nama package saat ini `pustaka_uts`. Jika dosen meminta format `pustaka_<NIM>`, buat project dengan nama tersebut atau sesuaikan `name` pada `pubspec.yaml`.
- Data disimpan sementara di memori. Buku yang ditambahkan akan hilang setelah aplikasi di-refresh, sesuai catatan soal.
- Project menggunakan `package:flutter/material.dart` (library Material bawaan Flutter). Jika dosen menyediakan package khusus `material_ui`, ikuti instruksi dan dependency dari dosen.
- Kode disusun sebagai bahan belajar. Pahami setiap bagian dan sesuaikan sendiri sebelum digunakan dalam ujian individu.
