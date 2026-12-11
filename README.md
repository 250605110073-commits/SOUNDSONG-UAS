# 🎵 SOUNDSONG — Aplikasi Pemutar Musik Berbasis Flutter

SOUNDSONG merupakan aplikasi pemutar musik berbasis mobile yang dikembangkan menggunakan **Flutter dan bahasa pemrograman Dart**. Aplikasi ini dirancang untuk memberikan pengalaman mendengarkan musik melalui antarmuka yang sederhana, modern, dan mudah digunakan.

SOUNDSONG memanfaatkan **iTunes Search API** untuk memperoleh informasi lagu dan URL audio preview, serta **Firebase** untuk mendukung proses autentikasi pengguna dan pengelolaan profil.

---

## 📌 Daftar Isi

1. [Deskripsi Proyek](#-deskripsi-proyek)
2. [Fitur Aplikasi](#-fitur-aplikasi)
3. [Teknologi yang Digunakan](#-teknologi-yang-digunakan)
4. [Tampilan Aplikasi](#-tampilan-aplikasi)
5. [Struktur Folder](#-struktur-folder)
6. [Persyaratan Sistem](#-persyaratan-sistem)
7. [Cara Menjalankan Aplikasi](#-cara-menjalankan-aplikasi)
8. [Konfigurasi Firebase](#-konfigurasi-firebase)
9. [Sumber Data Musik](#-sumber-data-musik)
10. [Pengujian Aplikasi](#-pengujian-aplikasi)
11. [Build APK](#-build-apk)
12. [Catatan Pengembangan](#-catatan-pengembangan)
13. [Repository](#-repository)

---

## 📖 Deskripsi Proyek

SOUNDSONG adalah aplikasi pemutar musik berbasis Android yang dikembangkan sebagai proyek Ujian Akhir Semester (UAS) mata kuliah Pemrograman Mobile.

Aplikasi ini menyediakan beberapa fitur utama, seperti autentikasi pengguna, pencarian lagu, pemutaran audio, riwayat pemutaran, daftar lagu favorit, kategori musik, serta pengaturan tema terang dan gelap.

Pengembangan aplikasi menggunakan Flutter sebagai framework utama, Firebase sebagai layanan backend, dan iTunes Search API sebagai sumber informasi musik.

## ✨ Fitur Aplikasi

Berikut merupakan fitur yang tersedia pada aplikasi SOUNDSONG:

- **Login:** Masuk ke aplikasi menggunakan akun pengguna.
- **Registrasi:** Membuat akun baru.
- **Home:** Menampilkan daftar lagu dan rekomendasi musik.
- **Search:** Mencari lagu berdasarkan judul atau nama artis.
- **Music Player:** Memutar audio preview lagu.
- **Mini Player:** Mengontrol pemutaran lagu melalui tampilan mini player.
- **History:** Menyimpan riwayat lagu yang pernah diputar.
- **Library:** Menampilkan koleksi lagu favorit.
- **Music Categories:** Menjelajahi lagu berdasarkan kategori atau genre musik.
- **Profile:** Melihat dan mengelola informasi profil pengguna.
- **Light Mode & Dark Mode:** Mengubah tampilan aplikasi sesuai preferensi.
- **Background Playback:** Mendukung pemutaran audio ketika aplikasi berada di latar belakang.
- **Media Notification:** Menampilkan kontrol pemutaran musik melalui notifikasi perangkat.

## 🛠️ Teknologi yang Digunakan

| Teknologi / Package | Kegunaan |
|---|---|
| Flutter | Framework pengembangan aplikasi mobile |
| Dart | Bahasa pemrograman |
| Firebase Authentication | Autentikasi pengguna |
| Cloud Firestore | Penyimpanan data profil |
| iTunes Search API | Mengambil informasi lagu |
| HTTP | Mengakses API |
| Just Audio | Memutar audio |
| Just Audio Background | Mendukung pemutaran audio di latar belakang |
| Shared Preferences | Menyimpan data lokal, seperti favorit dan riwayat |
| File Picker | Memilih file melalui perangkat |
| Material Design | Membangun tampilan antarmuka aplikasi |

## 🖼️ Tampilan Aplikasi

Berikut merupakan dokumentasi tampilan aplikasi SOUNDSONG.

### 1. Halaman Login

![Halaman Login](screenshots/login.png)

### 2. Halaman Registrasi

![Halaman Registrasi](screenshots/registrasi.png)

### 3. Halaman Home

![Halaman Home](screenshots/home.png)

### 4. Halaman Search

![Halaman Search](screenshots/search.png)

### 5. Halaman History

![Halaman History](screenshots/history.png)

### 6. Halaman Library

![Halaman Library](screenshots/library.png)

### 7. Halaman Profile

![Halaman Profile](screenshots/profile.png)

### 8. Tampilan Light Mode

![Light Mode](screenshots/lightmode.png)

### 9. Tampilan Dark Mode

![Dark Mode](screenshots/darkmode.png)

### 10. Mini Player

![Mini Player](screenshots/miniplayer.png)

### 11. Media Notification

![Media Notification](screenshots/notifikasi.png)

## 📂 Struktur Folder

Struktur direktori utama proyek SOUNDSONG:

```text
```text
UAS/
├── lib/
│   ├── firebase_options.dart
│   ├── main_itunes.dart
│   ├── app/
│   │   ├── app.dart
│   │   ├── auth_gate.dart
│   │   └── theme_controller.dart
│   ├── assets/
│   │   └── icon/
│   ├── auth/
│   │   └── auth_service.dart
│   ├── models/
│   │   └── itunes_song.dart
│   ├── screens/
│   │   ├── auth_page.dart
│   │   ├── history_page.dart
│   │   ├── home_page.dart
│   │   ├── library_page.dart
│   │   ├── main_page.dart
│   │   ├── profile_page.dart
│   │   └── search_page.dart
│   ├── services/
│   │   └── itunes_service.dart
│   ├── theme/
│   │   ├── app_colors.dart
│   │   └── app_theme.dart
│   └── widgets/
│       ├── app_logo.dart
│       ├── mini_player.dart
│       ├── song_artwork.dart
│       └── song_tile.dart
├── screenshots/
├── test/
├── pubspec.yaml
└── README.md
```

## 💻 Persyaratan Sistem

Sebelum menjalankan proyek, pastikan perangkat telah memiliki:

- Flutter SDK.
- Dart SDK.
- Android Studio atau Visual Studio Code.
- Android Emulator atau perangkat Android.
- Koneksi internet.
- Firebase Project yang telah dikonfigurasi.

## 🚀 Cara Menjalankan Aplikasi

1. Clone repository:

```bash
git clone https://github.com/250605110073-commits/SOUNDSONG-UAS.git
```

2. Masuk ke direktori proyek:

```bash
cd SOUNDSONG-UAS
```

3. Instal seluruh dependency:

```bash
flutter pub get
```

4. Jalankan aplikasi:

```bash
flutter run -t lib/main_itunes.dart
```

## 🔥 Konfigurasi Firebase

SOUNDSONG menggunakan Firebase untuk mendukung autentikasi dan pengelolaan data profil pengguna.

Layanan Firebase yang digunakan:

- Firebase Authentication untuk proses login dan registrasi.
- Cloud Firestore untuk menyimpan informasi profil pengguna.

Untuk menjalankan proyek menggunakan konfigurasi Firebase sendiri:

1. Buat proyek melalui [Firebase Console](https://console.firebase.google.com/).
2. Tambahkan aplikasi Android dengan application ID yang sesuai.
3. Konfigurasikan Firebase untuk proyek Flutter.
4. Letakkan file konfigurasi Android `google-services.json` pada direktori `android/app/`.
5. Sesuaikan konfigurasi Firebase Flutter melalui `firebase_options.dart`.
6. Aktifkan Firebase Authentication dan Cloud Firestore.

**Catatan:** File konfigurasi Firebase yang bersifat pribadi atau kredensial sensitif tidak boleh dibagikan secara sembarangan.

## 🎧 Sumber Data Musik

Aplikasi SOUNDSONG menggunakan **iTunes Search API** untuk memperoleh informasi musik, seperti:

- Judul lagu.
- Nama artis.
- Nama album.
- Gambar album.
- Genre musik.
- Tanggal rilis.
- URL audio preview.

API yang digunakan:

```text
https://itunes.apple.com/search
```

**Catatan:** Audio yang tersedia melalui iTunes Search API merupakan preview lagu. Oleh karena itu, durasi pemutaran mengikuti ketersediaan audio preview dari sumber API dan bukan merupakan akses ke seluruh lagu secara penuh.

## 🧪 Pengujian Aplikasi

Pengujian dilakukan untuk memastikan fitur dan fungsi utama aplikasi berjalan sesuai dengan tujuan pengembangan.

Perintah untuk menjalankan pengujian:

```bash
flutter analyze
```

```bash
flutter test
```

Pengujian mencakup pemeriksaan kode, komponen aplikasi, dan pengujian otomatis yang tersedia pada proyek.

## 📦 Build APK

Untuk membuat file APK versi release, jalankan perintah:

```bash
flutter build apk --release -t lib/main_itunes.dart
```

Setelah proses build berhasil, file APK dapat ditemukan pada direktori:

```text
build/app/outputs/flutter-apk/app-release.apk
```

File tersebut dapat digunakan untuk proses instalasi dan demonstrasi aplikasi pada perangkat Android yang kompatibel.

## 📝 Catatan Pengembangan

SOUNDSONG dikembangkan sebagai proyek pembelajaran Pemrograman Mobile dengan menerapkan beberapa konsep pengembangan aplikasi, yaitu:

- Pengembangan antarmuka menggunakan Flutter.
- Pemanfaatan API untuk memperoleh data secara dinamis.
- Integrasi Firebase untuk autentikasi dan penyimpanan data.
- Pengelolaan state dan navigasi aplikasi.
- Pemutaran audio menggunakan package Just Audio.
- Penyimpanan data lokal menggunakan Shared Preferences.
- Penerapan tema terang dan gelap.
- Pemisahan komponen kode berdasarkan fungsi dan tanggung jawabnya.

## 🔗 Repository

**GitHub Repository:**

[https://github.com/250605110073-commits/SOUNDSONG-UAS](https://github.com/250605110073-commits/SOUNDSONG-UAS)

---

**SOUNDSONG — Music Streaming Application**

Dikembangkan sebagai proyek Ujian Akhir Semester (UAS) mata kuliah Pemrograman Mobile.