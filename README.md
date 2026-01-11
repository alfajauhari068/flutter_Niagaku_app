<!-- @format -->

# Management UMKM App
https://github.com/alfajauhari068/flutterBackend_Niagaku_app
<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)

Aplikasi manajemen untuk Usaha Mikro Kecil Menengah (UMKM) yang membantu mengelola transaksi, stok barang, dan analisis penjualan secara real-time.

[Fitur](#fitur-utama) • [Instalasi](#instalasi) • [Struktur Proyek](#struktur-proyek) • [Database](#database) • [Kontribusi](#kontribusi)

</div>

---

## 📱 Tentang Aplikasi

Management UMKM App adalah aplikasi mobile yang dirancang khusus untuk memudahkan pemilik UMKM dalam mengelola bisnis mereka. Aplikasi ini menyediakan solusi terintegrasi untuk mencatat transaksi, mengelola stok barang, menganalisis keuntungan, dan memantau performa penjualan.

Dibangun dengan **Flutter** untuk memastikan kompatibilitas lintas platform dan performa tinggi.

---

## ✨ Fitur Utama

- 🔐 **Sistem Autentikasi** - Login dan registrasi pengguna yang aman
- 📊 **Dashboard Interaktif** - Visualisasi ringkasan transaksi dan penjualan
- 🛒 **Manajemen Transaksi** - Pencatatan dan riwayat transaksi penjualan
- 📦 **Manajemen Barang** - Kelola stok produk dengan mudah
- 💰 **Analisis Laba** - Laporan keuntungan dan margin penjualan
- 📈 **Laporan Penjualan** - Tracking dan analisis performa penjualan
- 👤 **Manajemen Profil** - Pengaturan akun dan preferensi pengguna
- 🔄 **Sinkronisasi Real-time** - Data terupdate melalui API backend

---

## 🚀 Instalasi & Setup

### Prasyarat

- Flutter SDK (v3.10.0 atau lebih tinggi)
- Dart SDK (terpasang otomatis dengan Flutter)
- Android SDK / Xcode (untuk development platform tertentu)
- Git

### Langkah Instalasi

1. **Clone Repository**

```bash
git clone https://github.com/username/management_umkm_app.git
cd management_umkm_app
```

2. **Install Dependencies**

```bash
flutter pub get
```

3. **Konfigurasi Backend API** (opsional)

   - Sesuaikan endpoint API di file `lib/services/api_service.dart`
   - Pastikan backend server sudah berjalan

4. **Run Aplikasi**

   Untuk Android:

   ```bash
   flutter run -d android
   ```

   Untuk iOS:

   ```bash
   flutter run -d ios
   ```

   Untuk Web:

   ```bash
   flutter run -d web
   ```

---

## 📁 Struktur Proyek

```
lib/
├── main.dart                 # Entry point aplikasi
├── pages/
│   ├── login_page.dart      # Halaman login
│   ├── register_page.dart   # Halaman registrasi
│   ├── dashboard_page.dart  # Dashboard utama
│   ├── detail_transaksi_page.dart  # Detail transaksi
│   ├── transaction.dart     # Transaksi
│   ├── barang/              # Modul manajemen barang
│   ├── laba/                # Modul analisis laba
│   ├── modal/               # Modal dialogs
│   ├── penjualan/           # Modul laporan penjualan
│   └── user/                # Modul manajemen pengguna
├── models/                  # Data models
├── services/
│   └── api_service.dart     # API communication layer
└── assets/
    └── images/              # Gambar dan aset visual

android/                      # Konfigurasi Android
ios/                         # Konfigurasi iOS
linux/                       # Konfigurasi Linux
macos/                       # Konfigurasi macOS
web/                         # Konfigurasi Web
windows/                     # Konfigurasi Windows
test/                        # Unit & Widget tests
```

---

## 🛠 Dependencies

| Package                      | Fungsi                            |
| ---------------------------- | --------------------------------- |
| `http: ^1.6.0`               | HTTP client untuk API requests    |
| `shared_preferences: ^2.2.0` | Local data storage & preferences  |
| `intl: ^0.19.0`              | Internalization & date formatting |
| `flutter_lints: ^6.0.0`      | Code quality linting              |

---

## 📊 Struktur Database

### Tabel Transaksi

```sql
CREATE TABLE transaksi (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tanggal DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(15,2) NOT NULL,
    laba DECIMAL(15,2) NOT NULL
) ENGINE=InnoDB;
```

### Tabel Detail Transaksi

```sql
CREATE TABLE detail_transaksi (
    id INT AUTO_INCREMENT PRIMARY KEY,
    transaksi_id INT NOT NULL,
    barang_id INT NOT NULL,
    jumlah INT NOT NULL,
    harga DECIMAL(15,2) NOT NULL,
    subtotal DECIMAL(15,2) NOT NULL,
    laba DECIMAL(15,2) NOT NULL,

    CONSTRAINT fk_transaksi
        FOREIGN KEY (transaksi_id)
        REFERENCES transaksi(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_barang
        FOREIGN KEY (barang_id)
        REFERENCES barang(id)
        ON DELETE RESTRICT
) ENGINE=InnoDB;
```

---

## 📱 Platform Support

| Platform | Status       |
| -------- | ------------ |
| Android  | ✅ Supported |
| iOS      | ✅ Supported |
| Web      | ✅ Supported |
| Linux    | ✅ Supported |
| macOS    | ✅ Supported |
| Windows  | ✅ Supported |

---

## 🔑 Fitur Keamanan

- ✅ Autentikasi login berbasis JWT (recommended)
- ✅ Local data encryption dengan SharedPreferences
- ✅ HTTPS untuk komunikasi API
- ✅ Input validation & sanitization
- ✅ Session management

---

## 📝 Panduan Penggunaan

### Login/Register

1. Buka aplikasi
2. Jika belum terdaftar, tap "Register" dan isi data diri
3. Login dengan username dan password

### Mencatat Transaksi

1. Dari dashboard, pilih "Transaksi Baru"
2. Pilih barang dan masukkan jumlah
3. Sistem otomatis menghitung total dan laba
4. Tap "Simpan" untuk mencatat transaksi

### Melihat Laporan

1. Navigate ke halaman Laba atau Penjualan
2. Pilih range tanggal yang diinginkan
3. Analisis data dan ekspor jika diperlukan

---

## 🐛 Troubleshooting

### Aplikasi tidak bisa connect ke API

- Pastikan backend server sudah berjalan
- Cek endpoint URL di `api_service.dart`
- Verifikasi firewall/network settings

### Build error pada Android

```bash
flutter clean
flutter pub get
flutter run
```

### Issue pada iOS

```bash
cd ios
pod deintegrate
pod install
cd ..
flutter run
```

---

## 🤝 Kontribusi

Kontribusi sangat diterima! Untuk berkontribusi:

1. Fork repository
2. Buat branch fitur (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push ke branch (`git push origin feature/AmazingFeature`)
5. Buat Pull Request

Pastikan kode mengikuti:

- Dart formatting standards
- Code dokumentation best practices
- Passing semua tests

---

## 📄 Lisensi

Proyek ini dilisensikan di bawah MIT License - lihat file [LICENSE](LICENSE) untuk detail.

---

## 👥 Kontributor

- **Tim Pengembang** - Pengembangan aplikasi
- **Backend Team** - Pengembangan API

---

## 📞 Support & Contact

Jika ada pertanyaan atau menemukan bug:

- 📧 Email: support@management-umkm.app
- 🐛 Issues: [GitHub Issues](../../issues)
- 💬 Discussions: [GitHub Discussions](../../discussions)

---

## 📚 Referensi & Resource

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [REST API Best Practices](https://restfulapi.net/)
- [Material Design Guidelines](https://material.io/design)

---

<div align="center">

**Made with ❤️ for UMKM Empowerment**

⭐ Jika proyek ini membantu Anda, berikan bintang di GitHub!

</div>
