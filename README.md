📝 My Notes

Aplikasi catatan harian dan berita berbasis Flutter dengan sistem akun pribadi.
Pengguna hanya dapat melihat dan mengedit data diri sendiri.

📖 Deskripsi Aplikasi

My Notes adalah aplikasi mobile yang dirancang untuk membantu pengguna mencatat aktivitas harian dan membaca berita atau informasi.
Aplikasi ini memiliki alur autentikasi sederhana (Signup & Login) dan setelah berhasil masuk, pengguna akan diarahkan ke halaman utama untuk mengelola catatan serta profil pribadi.

🎯 Tujuan Aplikasi

Menyediakan aplikasi catatan harian berbasis mobile

Menerapkan sistem signup dan login pada Flutter

Mengelola data pengguna secara personal (self access only)

Melatih navigasi, UI, dan state management Flutter

🛠️ Teknologi yang Digunakan

Flutter

Dart

Material Design

🧭 Struktur Navigasi Aplikasi

Splash / Welcome Screen
↓
Signup Screen
↓
Login Screen
↓
Home Screen

Home:

Catatan harian

Berita

Profil pengguna

🖥️ Desain & Alur Tiap Halaman
1️⃣ Splash / Welcome Screen

Tampilan sambutan awal aplikasi

Logo dan nama aplikasi

Teks: “Selamat datang di My Notes”

Durasi tampil singkat sebelum masuk ke halaman signup

2️⃣ Signup Screen

Judul: “Buat Akun”

Input:

Nama : p

Email / Username : p@gmail.com

Password : 12345678

Tombol Daftar

Setelah berhasil, bisa langsung masuk ke halaman home.

jika ingin login bisa

3️⃣ Login Screen

Judul: “Login”

Input:

Email / Username p@gmail.com 

Password 12345678

Tombol Masuk

Jika login berhasil, masuk ke Home Screen

4️⃣ Home Screen

Teks sambutan: “Selamat datang, [Nama]”

Menu utama:

Berita

Profil


7️⃣ Profil Pengguna

Menampilkan informasi diri pengguna

Data yang dapat dikelola:

Nama

Email / Username

bio

dan terdapat tombol logout.

Pengguna hanya dapat melihat dan mengedit data diri sendiri