# 🎵 SOUNDSONG

**SOUNDSONG** adalah aplikasi pemutar musik berbasis mobile yang dikembangkan menggunakan **Flutter** dan **Dart**. Aplikasi ini mengadaptasi konsep aplikasi streaming musik modern dengan tampilan dark mode dan aksen warna lime.

Aplikasi menggunakan iTunes Search API untuk mengambil informasi musik serta Firebase untuk autentikasi dan penyimpanan data profil pengguna.

---

## 📱 Fitur Aplikasi

### 1. Music
- Menampilkan daftar lagu.
- Mencari lagu berdasarkan judul atau nama artis.
- Menampilkan informasi lagu, artis, dan album.
- Menampilkan gambar sampul album.
- Kategori musik berdasarkan genre.
- Memutar preview audio.

### 2. Music Player
- Play dan Pause lagu.
- Mini Player.
- Progress bar pemutaran lagu.
- Informasi durasi pemutaran.
- Background Audio.
- Notifikasi musik dengan kontrol Play/Pause.

### 3. Library
- Menambahkan lagu ke Favorites.
- Melihat daftar lagu favorit.
- Menyimpan riwayat lagu yang pernah diputar.
- Menggunakan SharedPreferences untuk penyimpanan lokal.

### 4. User Authentication
- Register akun baru.
- Login menggunakan email dan password.
- Menampilkan profil pengguna.
- Logout akun.
- Menggunakan Firebase Authentication.

### 5. Cloud Database
- Menyimpan informasi profil pengguna.
- Menggunakan Cloud Firestore.
- Data pengguna disimpan berdasarkan UID.

---

## 🛠️ Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Flutter | Framework aplikasi |
| Dart | Bahasa pemrograman |
| iTunes Search API | Mengambil informasi musik |
| Firebase Authentication | Register dan Login |
| Cloud Firestore | Database profil pengguna |
| SharedPreferences | Penyimpanan lokal |
| just_audio | Pemutaran audio |
| just_audio_background | Background audio dan notifikasi |
| HTTP | Komunikasi dengan API |

---

## 📦 Dependencies

Package utama yang digunakan:

- `http`
- `just_audio`
- `just_audio_background`
- `shared_preferences`
- `firebase_core`
- `firebase_auth`
- `cloud_firestore`
- `cupertino_icons`

Versi package dapat dilihat pada file `pubspec.yaml`.

---

## 📂 Struktur Proyek

```text
UAS/
│
├── android/
│   └── app/
│       ├── google-services.json
│       └── src/
│
├── lib/
│   ├── main_itunes.dart
│   └── firebase_options.dart
│
├── test/
│   └── widget_test.dart
│
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

---

## 🚀 Cara Menjalankan Aplikasi

### 1. Clone Repository

```bash
git clone https://github.com/USERNAME/REPOSITORY.git
```

### 2. Masuk ke Folder Proyek

```bash
cd UAS
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Jalankan Aplikasi

```bash
flutter run -t lib/main_itunes.dart
```

Untuk menjalankan melalui Android Emulator:

```bash
flutter run -d emulator-5554 -t lib/main_itunes.dart
```

---

## 🔥 Konfigurasi Firebase

SOUNDSONG menggunakan Firebase untuk autentikasi dan database.

Layanan Firebase yang digunakan:

- Firebase Authentication
- Cloud Firestore

Untuk menjalankan proyek menggunakan konfigurasi Firebase sendiri:

1. Buat proyek melalui Firebase Console.
2. Tambahkan aplikasi Android dengan package name yang sesuai.
3. Aktifkan metode login Email/Password pada Firebase Authentication.
4. Buat Cloud Firestore Database.
5. Konfigurasikan Firebase menggunakan FlutterFire CLI.
6. Pastikan file `google-services.json` dan `firebase_options.dart` tersedia.

**Catatan:** Jangan mengunggah password, private key, atau kredensial rahasia ke repository publik. Periksa konfigurasi Firebase sebelum melakukan publikasi.

---

## 🌐 API yang Digunakan

### iTunes Search API

SOUNDSONG menggunakan iTunes Search API untuk memperoleh informasi musik.

Endpoint:

```text
https://itunes.apple.com/search
```

Data yang digunakan meliputi:

- Nama lagu.
- Nama artis.
- Nama album.
- Artwork atau gambar album.
- Genre musik.
- Tanggal rilis.
- URL preview audio.

Dokumentasi API:

https://developer.apple.com/library/archive/documentation/AudioVideo/Conceptual/iTuneSearchAPI/

**Catatan:** URL preview dari iTunes tidak selalu menyediakan lagu secara penuh.

---

## 💾 Penyimpanan Data

SOUNDSONG menggunakan dua jenis penyimpanan:

**Local Storage**
- Favorites.
- History.

Menggunakan SharedPreferences.

**Cloud Storage**
- UID pengguna.
- Nama pengguna.
- Email pengguna.
- Waktu pembuatan akun.

Menggunakan Cloud Firestore.

---

## 🎨 Tampilan Aplikasi

Konsep desain SOUNDSONG:

- Dark Mode.
- Lime Green Accent.
- Minimalist Interface.
- Music Streaming Inspired Design.

---

## ⚠️ Keterbatasan

- Audio dari iTunes berupa preview, bukan jaminan lagu penuh.
- Fitur pemutaran offline belum tersedia.
- Sinkronisasi Favorites dan History ke Cloud Firestore belum diimplementasikan.
- Jamendo API pernah diuji, tetapi belum digunakan sebagai sumber utama.

---

## 🔮 Rencana Pengembangan

Beberapa pengembangan yang dapat dilakukan:

- Sinkronisasi Favorites dengan Firebase.
- Sinkronisasi History dengan Firebase.
- Pengembangan fitur Light Mode.
- Pengembangan fitur offline playback dengan sumber audio yang memiliki izin penggunaan.
- Peningkatan desain antarmuka.
- Penambahan fitur pengelolaan profil pengguna.

---

## 👨‍💻 Developer

**Project Name:** SOUNDSONG  
**Platform:** Android  
**Framework:** Flutter  
**Programming Language:** Dart  
**Database:** Firebase Cloud Firestore  
**Authentication:** Firebase Authentication  
**Music API:** iTunes Search API

---

*Developed as a Mobile Programming Project.*