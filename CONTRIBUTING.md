# Kontribusi

## Alur kerja

- Satu perubahan satu cabang dan satu PR; `main` hanya maju secara fast-forward.
- Pesan commit mengikuti [Conventional Commits](https://www.conventionalcommits.org/id/v1.0.0/).
- Catat perubahan pengguna di `CHANGELOG.md`.

## Kode

- Seluruh kode IDE berekstensi `.alur`; GUI memakai paket `gui` dari `alur-pustaka`.
- Nama berkas, folder, dan kode berbahasa Indonesia (`GLOSARIUM.md`).
- Kode netral dipisah dari kode per sistem operasi.
- Satu konsep satu modul dan satu lapisan; ketergantungan hanya ke bawah.
- Skrip: `ps1` untuk Windows, `sh` untuk Linux.

## Membangun

```
.\skrip\siapkan.ps1
.\skrip\uji.ps1
```

Paket pihak lain disalin ke `sumber/vendor/` dengan `alur vendor`, dikunci di `sumber/alur.kunci`.

## Versi dan rilis

- Satu versi SemVer di `alur.paket`.
- Target minimum: Windows 10 versi 1703.
- Tag `v<versi>` menjalankan `rilis.yml`: zip Windows dan SHA-256 ke Release.

## CI dan uji

- Kompilasi memakai `alur` hasil bangun `main` terbaru.
- Perubahan kode digabung setelah build dan tes lulus.

## Keamanan

- Jalankan proses dengan argumen berupa larik, tanpa shell.
- `alur` dicari dari jalur tepercaya, bukan folder dokumen.
- Batasi ukuran berkas dan keluaran.
