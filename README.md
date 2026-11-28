# 📚 NusaBookstore

Aplikasi toko buku sederhana berbasis **Flutter** yang menerapkan **State Management menggunakan Provider**. Dibuat sebagai tugas Sesi 4 – Navigasi dan Routing.

## ✨ Fitur

- **Katalog Buku** – menampilkan 5 buku dalam bentuk `Card` pada `ListView`.
- **Keranjang Belanja** – tambah, kurangi, dan hapus buku, lengkap dengan total item dan total pembayaran dalam format Rupiah.
- **Badge Keranjang** – jumlah item pada ikon keranjang di `AppBar` berubah otomatis.
- **Light / Dark Mode** – tema berubah langsung di seluruh aplikasi lewat tombol di `AppBar`.
- **Checkout** – menampilkan `SnackBar` konfirmasi lalu mengosongkan keranjang.
- **Empty State** – tampilan khusus saat keranjang masih kosong.

## 🧠 State Management

| Provider | Tanggung jawab |
|---|---|
| `CartProvider` | Menyimpan daftar buku di keranjang, `addItem()`, `removeItem()`, `clearCart()`, `totalItems`, `totalPrice`. Setiap perubahan memanggil `notifyListeners()`. |
| `ThemeProvider` | Menyimpan status Light/Dark Mode dan `toggleTheme()`. |

Kedua provider didaftarkan pada root aplikasi menggunakan `MultiProvider`. UI membaca data dengan `Consumer` / `context.watch()` dan mengubah data dengan `context.read()`.

## 📁 Struktur Folder

```
lib/
├── models/
│   └── book.dart
├── providers/
│   ├── cart_provider.dart
│   └── theme_provider.dart
├── screens/
│   ├── catalog_screen.dart
│   └── cart_screen.dart
└── main.dart
```

## 🖼️ Screenshot

### Halaman Katalog – Light Mode & Dark Mode

| Light Mode | Dark Mode |
|:---:|:---:|
<img width="982" height="817" alt="Screenshot 2026-11-28 233527" src="https://github.com/user-attachments/assets/14c1bb84-fbb6-4534-b042-92ed43e52093" />
<img width="980" height="817" alt="Screenshot 2026-11-28 233607" src="https://github.com/user-attachments/assets/7b69da73-65d8-45ee-93fe-49062dd1b5df" />


### Badge Jumlah Keranjang
<img width="975" height="810" alt="Screenshot 2026-11-28 233632" src="https://github.com/user-attachments/assets/569c7273-b66e-4d51-9e3b-8d944a7989cf" />


### Halaman Keranjang Belanja & Total Harga
<img width="982" height="815" alt="Screenshot 2026-11-28 233645" src="https://github.com/user-attachments/assets/25dcf9a0-c500-4ede-a860-ef8f9277d633" />


| 3 buku – Rp 290.000 | 5 buku – Rp 485.000 |
|:---:|:---:|
<img width="982" height="813" alt="Screenshot 2026-11-28 233706" src="https://github.com/user-attachments/assets/f5d5c297-f110-4150-aa08-a658982f4d50" />


### Checkout & Keranjang Kosong

| SnackBar setelah checkout | Keranjang kosong |
|:---:|:---:|
<img width="992" height="837" alt="Screenshot 2026-11-28 233719" src="https://github.com/user-attachments/assets/30de0499-e85b-4716-877f-b77fc49d22c1" />
<img width="982" height="812" alt="Screenshot 2026-11-28 233746" src="https://github.com/user-attachments/assets/381baa8e-e550-41f7-ac0f-5e6cd4cd8291" />


## 🚀 Cara Menjalankan

1. Pastikan [Flutter SDK](https://docs.flutter.dev/get-started/install) sudah terpasang.
2. Clone repository ini:
   ```bash
   git clone https://github.com/<username>/<nama-repository>.git
   cd <nama-repository>
   ```
3. Install dependency:
   ```bash
   flutter pub get
   ```
4. Jalankan aplikasi (emulator, HP, atau browser):
   ```bash
   flutter run
   ```

## 🛠️ Teknologi

- [Flutter](https://flutter.dev/) & Dart
- [provider](https://pub.dev/packages/provider)

## 👤 Pembuat

- **Nama:** Siti Nurmeilani
- **NIM:**  20240040243
