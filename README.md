<div align="center">

<img src="assets/moneylog-logo-1024.png" alt="MoneyLog logo" width="140" />

# MoneyLog

**Aplikasi pencatatan pengeluaran harian yang ringan, cepat, dan tetap berfungsi tanpa internet.**

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Hive](https://img.shields.io/badge/Database-Hive-FFCA28)](https://docs.hivedb.dev)
[![Provider](https://img.shields.io/badge/State-Provider-6A5AE0)](https://pub.dev/packages/provider)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-lightgrey)]()

</div>

---

## 📖 Tentang Proyek

**MoneyLog** adalah aplikasi mobile berbasis **Flutter** yang membantu pengguna mencatat pengeluaran harian mereka dengan cara yang paling sederhana — **tiga ketukan, satu transaksi tersimpan.**

Berbeda dengan aplikasi keuangan lain yang rumit, MoneyLog dirancang dengan tiga prinsip:

- ⚡ **Cepat & Ringan** — input pengeluaran dalam hitungan detik.
- 📴 **Offline-first** — tidak butuh internet, tidak butuh login.
- 🔒 **Privat secara default** — semua data tersimpan lokal di perangkat.

---

## ✨ Fitur Utama

| Fitur | Deskripsi |
|---|---|
| 💰 **Ringkasan Bulanan** | Total pengeluaran bulan berjalan langsung terlihat saat aplikasi dibuka. |
| 🏷️ **5 Kategori Cepat** | Makan, Transport, Belanja, Tagihan, Lain-lain. |
| 📅 **Riwayat per Bulan** | Geser bulan untuk melihat total dan rincian transaksi setiap harinya. |
| 📝 **Catatan Opsional** | Tambahkan catatan singkat di setiap pengeluaran. |
| 🌐 **100% Offline** | Database lokal Hive — tanpa server, tanpa langganan, tanpa iklan. |

---

## 📱 Tampilan Aplikasi

<div align="center">

| Beranda | Tambah Pengeluaran | Riwayat |
|:---:|:---:|:---:|
| <img src="assets/screen-home.png" width="240" /> | <img src="assets/screen-add.png" width="240" /> | <img src="assets/screen-history.png" width="240" /> |

</div>

---

## 🏗️ Arsitektur

MoneyLog menggunakan arsitektur sederhana berbasis **Provider pattern** untuk memisahkan UI, logika, dan penyimpanan data.

```
┌──────────────┐    ┌──────────────┐    ┌──────────────┐    ┌──────────────┐
│   Pengguna   │ ─► │ Flutter UI   │ ─► │   Provider   │ ─► │   Hive Box   │
│   (Action)   │    │   (View)     │    │   (State)    │    │  (Storage)   │
└──────────────┘    └──────────────┘    └──────────────┘    └──────────────┘
                            ▲                   │                   │
                            └─── notifyListeners() ◄────── data tersimpan
```

**Alur data:**
1. Pengguna mengetuk tombol **+ Tambah** dan mengisi form.
2. Widget UI memanggil method pada `TransactionProvider`.
3. Provider menjalankan logika dan memanggil `notifyListeners()`.
4. Data disimpan permanen di **Hive Box** pada perangkat.
5. UI otomatis rebuild dengan data terbaru.

---

## 🛠️ Tech Stack

| Layer | Teknologi | Alasan |
|---|---|---|
| **UI Framework** | [Flutter](https://flutter.dev) | Satu codebase untuk Android & iOS, performa native. |
| **Bahasa** | [Dart](https://dart.dev) | Bahasa modern, type-safe, didukung penuh oleh Flutter. |
| **Database** | [Hive](https://docs.hivedb.dev) | Key-value store ringan, super cepat, jalan di perangkat. |
| **State Management** | [Provider](https://pub.dev/packages/provider) | Idiomatis Flutter, mudah di-test, reactive. |

---

## 🚀 Cara Menjalankan

### Prasyarat

- [Flutter SDK](https://flutter.dev/docs/get-started/install) `>= 3.0.0`
- [Dart SDK](https://dart.dev/get-dart) `>= 3.0.0`
- Android Studio / VS Code dengan plugin Flutter
- Emulator atau perangkat fisik (Android / iOS)

### Instalasi

```bash
# 1. Clone repositori ini
git clone https://github.com/GirindraSW/moneylog.git
cd moneylog

# 2. Install dependencies
flutter pub get

# 3. Generate Hive type adapters (jika diperlukan)
flutter pub run build_runner build --delete-conflicting-outputs

# 4. Jalankan aplikasi
flutter run
```

### Build Release

```bash
# Android APK
flutter build apk --release

# Android App Bundle (untuk Play Store)
flutter build appbundle --release

# iOS
flutter build ios --release
```

---

## 📁 Struktur Folder

```
moneylog/
├── lib/
│   ├── main.dart                  # Entry point aplikasi
│   ├── models/
│   │   └── transaction.dart       # Model data transaksi (Hive)
│   ├── providers/
│   │   └── transaction_provider.dart  # State management
│   ├── screens/
│   │   ├── home_screen.dart       # Beranda
│   │   ├── add_screen.dart        # Form tambah pengeluaran
│   │   └── history_screen.dart    # Riwayat per bulan
│   ├── widgets/                   # Reusable components
│   └── utils/                     # Helpers & constants
├── assets/
│   └── images/
├── pubspec.yaml
└── README.md
```

---

## 🗺️ Roadmap

- [x] **Q2 2026** — MVP rilis (pencatatan, kategori, ringkasan, riwayat)
- [ ] **Q3 2026** — Grafik tren mingguan, limit anggaran, notifikasi, ekspor CSV
- [ ] **Q4 2026** — Backup cloud terenkripsi, sinkronisasi multi-perangkat, mode keluarga
- [ ] **2027** — Pencatatan pemasukan, auto-kategorisasi AI, MoneyLog Pro

---

## 🤝 Kontribusi

Kontribusi sangat dihargai! Untuk berkontribusi:

1. **Fork** repositori ini
2. Buat branch fitur baru (`git checkout -b feature/fitur-keren`)
3. Commit perubahan (`git commit -m 'feat: tambah fitur keren'`)
4. Push ke branch (`git push origin feature/fitur-keren`)
5. Buka **Pull Request**

Mohon ikuti [Conventional Commits](https://www.conventionalcommits.org/) untuk pesan commit.

---

## 📄 Lisensi

Distribusikan di bawah **MIT License**. Lihat `LICENSE` untuk informasi lebih lanjut.

---

## 👤 Kontak

**Girindra Sulistiyo Wardoyo** — [@GirindraSW](https://github.com/GirindraSW) — Girindrasulistiyowardoyo@gmail.com

Link proyek: [https://github.com/GirindraSW/moneylog](https://github.com/GirindraSW/moneylog)

---

<div align="center">

**⭐ Jika proyek ini bermanfaat, jangan lupa beri bintang!**

Dibuat dengan ❤️ menggunakan Flutter

</div>
