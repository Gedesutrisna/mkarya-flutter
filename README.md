# mKarya - Freelancer Platform Mobile App

**mKarya** adalah aplikasi mobile berbasis Flutter (Dart) yang menghubungkan penyedia jasa independen (freelancer) dengan klien secara praktis, terstruktur, dan efisien.

Aplikasi ini dirancang menggunakan pendekatan arsitektur **Feature-First MVVM (Model-View-ViewModel)** dengan **Repository Pattern**, memudahkan pengelolaan kode secara modular, terisolasi, dan mudah diperluas (*scalable*).

---

## 📱 Fitur Utama

### 1. Katalog & Input Jasa (Product Management)
- **Katalog Layanan**: Menampilkan daftar jasa freelancer dengan filter kategori (Design, Web Dev, Mobile Dev, Writing, Marketing) dan fitur pencarian.
- **Detail Jasa**: Informasi lengkap mengenai lingkup pekerjaan, harga, estimasi waktu pengerjaan, dan profil freelancer.
- **Input Layanan**: Form publikasi jasa baru bagi freelancer lengkap dengan validasi data.

### 2. Pemesanan Jasa (Booking System)
- **Form Booking**: Pemesanan jasa dengan spesifikasi kebutuhan klien, kontak, dan target batas waktu pengerjaan (*deadline*).
- **Manajemen Order**: Pelacakan status pemesanan secara bertahap (*Menunggu*, *Diproses*, *Selesai*, *Dibatalkan*).
- **Update Status**: Kemudahan mengubah progres pengerjaan pesanan secara langsung.

### 3. Laporan & Analisis (Report & Analytics)
- **Ringkasan Pendapatan**: Rekapitulasi total omset/pemasukan dari transaksi yang telah selesai dikerjakan.
- **Metrik Kinerja**: Statistik jumlah pesanan selesai, pesanan aktif, pesanan tertunda, dan tingkat keberhasilan (*completion rate*).
- **Riwayat Transaksi**: Rincian riwayat order yang berhasil diselesaikan beserta data klien dan tanggal transaksi.

---

## 🏗️ Arsitektur & Struktur Folder

Aplikasi menggunakan pola **Feature-First MVVM** dengan pembagian modul sebagai berikut:

```
lib/
├── core/                         # Komponen global & utilitas
│   ├── theme/app_theme.dart      # Tema visual (Material 3)
│   ├── utils/formatters.dart     # Formatter mata uang & tanggal
│   └── widgets/                  # Reusable UI widgets
│
├── features/                     # Modul fitur terisolasi
│   ├── product/                  # Fitur manajemen & katalog produk/jasa
│   │   ├── data/                 # Model & Repository
│   │   └── presentation/         # Provider (ViewModel) & Layar UI
│   │
│   ├── booking/                  # Fitur pemesanan & order jasa
│   │   ├── data/                 # Model & Repository
│   │   └── presentation/         # Provider (ViewModel) & Layar UI
│   │
│   └── report/                   # Fitur laporan keuangan & metrik
│       ├── data/                 # Model & Repository
│       └── presentation/         # Provider (ViewModel) & Layar UI
│
└── main.dart                     # Entry point & Dependency Injection
```

---

## 🛠️ Tech Stack & Dependensi

- **Framework**: [Flutter](https://flutter.dev) (Dart SDK ^3.8)
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **Formatting**: [intl](https://pub.dev/packages/intl)
- **ID Generator**: [uuid](https://pub.dev/packages/uuid)
- **Icon Set**: Cupertino Icons & Material Icons

---

## 🚀 Memulai (Getting Started)

### Prasyarat
- Flutter SDK telah terpasang di sistem.
- Emulator Android / iOS atau perangkat fisik yang terhubung.

### Instalasi & Menjalankan Aplikasi

1. Clone repositori:
   ```bash
   git clone <URL_REPOSITORY>
   cd mkarya
   ```

2. Pasang semua dependensi package:
   ```bash
   flutter pub get
   ```

3. Jalankan pengujian:
   ```bash
   flutter test
   ```

4. Jalankan aplikasi:
   ```bash
   flutter run
   ```
