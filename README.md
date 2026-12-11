# 🎵 SOUNDSONG — Aplikasi Streaming Musik Berbasis Flutter

\<p align="center">   \<strong>Aplikasi pemutar musik berbasis mobile dengan tampilan modern, fitur pencarian lagu, autentikasi pengguna, dan pemutaran audio.\</strong> \</p>

\<p align="center">   \<img src="[https://img.shields.io/badge/Flutter-Mobile%20Development-02569B?logo=flutter](https://img.shields.io/badge/Flutter-Mobile%20Development-02569B?logo=flutter)" alt="Flutter">   \<img src="[https://img.shields.io/badge/Dart-Programming%20Language-0175C2?logo=dart](https://img.shields.io/badge/Dart-Programming%20Language-0175C2?logo=dart)" alt="Dart">   \<img src="[https://img.shields.io/badge/Firebase-Backend-FFCA28?logo=firebase](https://img.shields.io/badge/Firebase-Backend-FFCA28?logo=firebase)" alt="Firebase">   \<img src="[https://img.shields.io/badge/Platform-Android-3DDC84?logo=android](https://img.shields.io/badge/Platform-Android-3DDC84?logo=android)" alt="Android"> \</p>

---

## 📌 Deskripsi Proyek

**SOUNDSONG** merupakan aplikasi pemutar musik berbasis mobile yang dikembangkan menggunakan Flutter dan bahasa pemrograman Dart. Aplikasi ini dirancang untuk memberikan pengalaman mendengarkan musik melalui antarmuka yang sederhana, modern, dan mudah digunakan.

SOUNDSONG menggunakan **iTunes Search API** untuk memperoleh informasi lagu, seperti judul, nama artis, album, gambar sampul, dan URL audio preview. Firebase digunakan untuk mendukung proses autentikasi dan pengelolaan profil pengguna.

Aplikasi ini juga menyediakan fitur pencarian lagu, kategori musik, favorit, riwayat pemutaran, serta pengaturan tampilan Light Mode dan Dark Mode.

Proyek ini dikembangkan sebagai bagian dari tugas Ujian Akhir Semester (UAS) mata kuliah Pemrograman Mobile.

## ✨ Fitur Utama

| Fitur                 | Deskripsi                                                                  |
| --------------------- | -------------------------------------------------------------------------- |
| 🔐 Login              | Masuk ke aplikasi menggunakan akun pengguna.                               |
| 📝 Registrasi         | Membuat akun pengguna baru.                                                |
| 🏠 Home               | Menampilkan daftar dan rekomendasi lagu.                                   |
| 🔎 Search             | Mencari lagu berdasarkan judul atau artis.                                 |
| 🎼 Kategori Musik     | Mengelompokkan lagu berdasarkan genre.                                     |
| ▶️ Music Player       | Memutar, menjeda, dan melanjutkan audio.                                   |
| ❤️ Favorites          | Menyimpan lagu ke daftar favorit.                                          |
| 🕘 History            | Menampilkan riwayat lagu yang pernah diputar.                              |
| 👤 Profile            | Menampilkan informasi profil pengguna.                                     |
| 🌙 Dark Mode          | Menggunakan tampilan gelap.                                                |
| ☀️ Light Mode         | Menggunakan tampilan terang.                                               |
| 🎧 Mini Player        | Mengontrol pemutaran lagu dari tampilan aplikasi.                          |
| 🔔 Media Notification | Menampilkan informasi dan kontrol pemutar musik pada notifikasi perangkat. |

## 🛠️ Teknologi yang Digunakan

| Teknologi               | Kegunaan                                                            |
| ----------------------- | ------------------------------------------------------------------- |
| Flutter                 | Framework pengembangan aplikasi mobile.                             |
| Dart                    | Bahasa pemrograman aplikasi.                                        |
| iTunes Search API       | Mengambil informasi lagu dan audio preview.                         |
| Firebase Authentication | Mengelola autentikasi pengguna.                                     |
| Cloud Firestore         | Menyimpan data profil pengguna.                                     |
| Just Audio              | Mengelola pemutaran audio.                                          |
| Just Audio Background   | Mendukung pemutaran audio di latar belakang dan notifikasi media.   |
| Shared Preferences      | Menyimpan data lokal seperti favorit, riwayat, dan preferensi tema. |

## 🖼️ Tampilan Aplikasi

Aplikasi SOUNDSONG memiliki beberapa halaman utama:

1. Halaman Login
2. Halaman Registrasi
3. Halaman Home
4. Halaman Search
5. Halaman History
6. Halaman Library
7. Halaman Profile
8. Tampilan Light Mode dan Dark Mode
9. Mini Player
10. Media Notification

*Dokumentasi gambar tampilan aplikasi dapat ditambahkan pada bagian ini apabila screenshot sudah dimasukkan ke dalam repository.*

## 📂 Struktur Proyek

Struktur utama proyek SOUNDSONG:

```text
UAS/
│
├── android/
│   └── app/
│       └── google-services.json
│
├── assets/
│   └── icon/
│       └── soundsong_icon.png
│
├── lib/
│   ├── auth/
│   ├── models/
│   ├── screens/
│   ├── services/
│   ├── theme/
│   ├── widgets/
│   ├── firebase_options.dart
│   └── main_itunes.dart
│
├── test/
│
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
└── README.md
```

Keterangan:

- `android/` : Konfigurasi platform Android.
- `assets/` : Menyimpan aset aplikasi, termasuk ikon.
- `lib/` : Menyimpan kode sumber utama aplikasi.
- `lib/auth/` : Bagian autentikasi pengguna.
- `lib/models/` : Model data aplikasi.
- `lib/screens/` : Halaman antarmuka aplikasi.
- `lib/services/` : Pengelolaan layanan dan proses data.
- `lib/theme/` : Pengaturan tema aplikasi.
- `lib/widgets/` : Komponen antarmuka yang digunakan kembali.
- `test/` : Berkas pengujian aplikasi.
- `pubspec.yaml` : Konfigurasi proyek dan dependensi Flutter.
- `README.md` : Dokumentasi proyek.

## 💻 Persyaratan Sistem

Sebelum menjalankan aplikasi, pastikan perangkat sudah memiliki:

1. Flutter SDK.
2. Dart SDK yang sesuai dengan ketentuan pada `pubspec.yaml`.
3. Android Studio atau Visual Studio Code.
4. Android SDK.
5. Android Emulator atau perangkat Android.
6. Koneksi internet untuk mengambil data lagu dari API dan menggunakan layanan Firebase.

Untuk memeriksa instalasi Flutter, jalankan:

```bash
flutter --version
flutter doctor
```

## 🚀 Cara Menjalankan Aplikasi

### 1. Clone Repository

Buka terminal atau PowerShell, kemudian jalankan:

```bash
git clone https://github.com/250605110073-commits/SOUNDSONG-UAS.git
```

### 2. Masuk ke Folder Proyek

```bash
cd SOUNDSONG-UAS
```

### 3. Buka Proyek di Visual Studio Code

```bash
code .
```

### 4. Install Dependencies

Jalankan perintah berikut untuk mengunduh seluruh package yang dibutuhkan:

```bash
flutter pub get
```

### 5. Periksa Perangkat yang Terhubung

```bash
flutter devices
```

Pastikan Android Emulator atau perangkat Android sudah terdeteksi.

### 6. Jalankan Aplikasi

SOUNDSONG menggunakan file `main_itunes.dart` sebagai entry point aplikasi.

Jalankan perintah:

```bash
flutter run -t lib/main_itunes.dart
```

Tunggu hingga proses build selesai dan aplikasi terbuka pada emulator atau perangkat Android.

## 🔥 Konfigurasi Firebase

SOUNDSONG menggunakan Firebase untuk autentikasi dan pengelolaan data profil pengguna.

Konfigurasi Firebase pada proyek Android menggunakan:

- `android/app/google-services.json`
- `lib/firebase_options.dart`

Jika menggunakan konfigurasi Firebase proyek yang sudah tersedia, pastikan kedua file konfigurasi tersebut sesuai dengan proyek Firebase yang digunakan.

Jika ingin menghubungkan aplikasi ke proyek Firebase milik sendiri:

1. Buat proyek melalui Firebase Console.
2. Tambahkan aplikasi Android dengan application ID `com.example.sound_song_uas`.
3. Unduh file `google-services.json` dan letakkan pada folder `android/app/`.
4. Konfigurasikan Firebase untuk Flutter menggunakan FlutterFire CLI.
5. Aktifkan Firebase Authentication sesuai metode login yang digunakan aplikasi.
6. Buat database Cloud Firestore.
7. Sesuaikan Firestore Security Rules agar data pengguna terlindungi.

Dokumentasi Firebase:

- [Firebase Console](https://console.firebase.google.com/)
- [Firebase Authentication](https://firebase.google.com/docs/auth)
- [Cloud Firestore](https://firebase.google.com/docs/firestore)

## 🌐 API yang Digunakan

SOUNDSONG menggunakan iTunes Search API untuk mengambil informasi lagu secara dinamis.

API tersebut menyediakan informasi seperti:

- Judul lagu.
- Nama artis.
- Nama album.
- Gambar sampul album.
- URL audio preview.
- Genre dan informasi lagu lainnya.

Dokumentasi API:

[Apple iTunes Search API](https://developer.apple.com/library/archive/documentation/AudioVideo/Conceptual/iTuneSearchAPI/)

**Catatan:** Audio yang diperoleh dari iTunes Search API merupakan preview lagu. Durasi dan ketersediaannya mengikuti data yang disediakan oleh API. Aplikasi ini tidak mengklaim menyediakan pemutaran seluruh lagu secara penuh atau fitur unduhan musik offline.

## 🧪 Pengujian Aplikasi

Untuk menjalankan pengujian otomatis Flutter:

```bash
flutter test
```

Untuk memeriksa kualitas dan kemungkinan masalah pada kode:

```bash
flutter analyze
```

Kedua perintah tersebut dapat digunakan untuk membantu memastikan kode aplikasi berjalan sesuai dengan standar analisis dan pengujian Flutter.

## 📦 Membuat APK

Untuk menghasilkan file APK release, jalankan:

```bash
flutter build apk --release -t lib/main_itunes.dart
```

File APK hasil build dapat ditemukan pada:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## 🔒 Keamanan dan Konfigurasi

Beberapa hal yang perlu diperhatikan:

- Jangan memasukkan password, private key, atau Firebase Service Account ke dalam repository publik.
- Terapkan Firestore Security Rules yang sesuai.
- Batasi penggunaan API key berdasarkan kebutuhan platform dan layanan.
- Gunakan konfigurasi Firebase yang sesuai dengan aplikasi.
- Jangan menyimpan informasi rahasia pengguna secara langsung di dalam source code.

## 👨‍💻 Repository

Source code lengkap aplikasi SOUNDSONG dapat diakses melalui GitHub:

[**SOUNDSONG — GitHub Repository**](https://github.com/250605110073-commits/SOUNDSONG-UAS)

## 📚 Dokumentasi

Proyek ini dikembangkan untuk memenuhi tugas Ujian Akhir Semester (UAS) mata kuliah Pemrograman Mobile.

Dokumentasi meliputi:

- Source code aplikasi.
- Perancangan sistem.
- Implementasi antarmuka.
- Pengujian fitur aplikasi.
- Laporan hasil pengembangan.

---

\<p align="center">
&#x20; \<strong>SOUNDSONG\</strong>\<br>
&#x20; \<em>Discover Music, Enjoy Every Moment.\</em>
\</p>
