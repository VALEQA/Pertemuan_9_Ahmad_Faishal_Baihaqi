# 📱 Pemrograman Mobile — Pertemuan 9

Tugas mata kuliah **Pemrograman Mobile** pertemuan 9 oleh Ahmad Faishal Baihaqi.

| Keterangan | Isi |
|---|---|
| Nama | Ahmad Faishal Baihaqi |
| NIM | 20240801192 |
| Program Studi | Ilmu Komputer |
| Universitas | Universitas Esa Unggul |
| Mata Kuliah | Pemrograman Mobile |
| Dosen | Bayu Sulistiyanto Ipung Sutejo |

🌐 **Demo online:** https://pertemuan9-afb.vercel.app/

---

## 📄 Isi Aplikasi

Satu halaman Flutter (Material 3) yang menampilkan:

- Kartu identitas (nama, NIM, mata kuliah, dosen)
- Demo interaksi: counter dengan tombol **Tambah** dan **Reset**

```text
lib/main.dart        # seluruh UI (Pertemuan9App, HomePage, CounterDemo)
test/widget_test.dart # widget test: identitas tampil + counter berfungsi
```

## 🚀 Menjalankan Lokal

```bash
flutter pub get
flutter run                # Android / desktop
flutter run -d chrome      # browser
flutter test               # jalankan widget test
```

## 📦 Build Web

```bash
flutter build web --release
# hasil: build/web/  (tidak di-commit, dibangun otomatis oleh Vercel)
```

## ☁️ Deployment

Hosting memakai **Vercel** dan terhubung langsung ke repo GitHub ini:

- Framework preset: **Other**
- Install/Build Command: lihat [`scripts/vercel-build.sh`](scripts/vercel-build.sh)
  (mengunduh Flutter SDK lalu `flutter build web --release`)
- Output Directory: `build/web`
- Setiap `git push` ke `main` memicu build & deploy otomatis

Konfigurasi lengkap ada di [`vercel.json`](vercel.json).

---

Proyek tugas akademik — bebas dipakai sebagai referensi belajar.

Achievement workflow test.
