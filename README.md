# Passger - Minimalist Password Manager

Proyek ini adalah proyek pribadi untuk uji coba membuat aplikasi Android menggunakan **Flutter**. Dibuat hanya untuk memenuhi rasa penasaran dalam mengeksplorasi pengembangan aplikasi mobile, manajemen database lokal, dan integrasi otentikasi biometrik.

## Struktur Kode Aplikasi

Aplikasi ini mengikuti pola arsitektur yang memisahkan logika data, state management, dan antarmuka pengguna (UI). Seluruh kode inti berada di folder `lib/`:

### 📂 `data/`

Bagian yang menangani penyimpanan data lokal menggunakan SQLite.

- **`database_helper.dart`**: Pengaturan awal dan koneksi database.
- **`entity/`**: Definisi model data (`PasswordEntity`).
- **`dao/`**: Object akses data (`PasswordDao`) untuk query SQL.
- **`repository/`**: Abstraksi sumber data sebagai jembatan ke ViewModel.

### 📂 `services/`

Layanan pendukung fungsionalitas aplikasi.

- **`auth_service.dart`**: Menangani otentikasi PIN (via Secure Storage) dan otentikasi biometrik (via Local Auth).

### 📂 `viewmodels/`

Pusat logika bisnis dan manajemen status menggunakan `ChangeNotifier`.

- **`password_viewmodel.dart`**: Mengontrol status daftar password, proses loading, dan pencarian.

### 📂 `ui/`

Seluruh komponen visual dan navigasi.

- **`screens/`**:
  - `auth_screen.dart`: Layar login/set PIN.
  - `home_screen.dart`: Dashboard utama dengan tampilan grid.
  - `edit_entry_screen.dart`: Formulir tambah/ubah data.
- **`widgets/`**: Komponen modular seperti `password_generator_sheet.dart`.

## Teknologi Utama

- **Flutter SDK**
- **SQLite (`sqflite`)**: Database lokal.
- **Secure Storage**: Penyimpanan PIN yang aman.
- **Local Auth**: Integrasi sidik jari/Face ID.
- **Material 3**: Desain UI modern.
