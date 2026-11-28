# NusaBookstore (Tugas Sesi 4)

Aplikasi toko buku sederhana dengan **State Management (Provider)** dan
**Navigasi & Routing** (named routes + transisi halaman animasi).
Tampilan penuh warna & interaktif: gradient AppBar, aksen warna unik tiap buku,
badge keranjang beranimasi, total harga yang "berhitung" saat berubah,
dan perpindahan Light/Dark Mode yang halus.

## Cara Menjalankan
1. Buat folder platform (android/ios/dll):
   `flutter create --org com.nusaputra.ppm --project-name tugas_sesi_4 .`
   (jika ditanya soal berkas yang sudah ada, pertahankan berkas milik Anda)
2. `flutter pub get`
3. `flutter run`
4. (opsional) `flutter test`

## Struktur
lib/
  main.dart                 -> MultiProvider + MaterialApp + named routes
  routes/app_routes.dart    -> definisi route & transisi
  models/book.dart, cart_item.dart
  providers/cart_provider.dart, theme_provider.dart
  screens/catalog_screen.dart, cart_screen.dart
  widgets/                  -> book_card, cart_badge, gradient_app_bar, gradient_button
  theme/app_theme.dart      -> palet warna Light & Dark
  utils/format.dart         -> format Rupiah

## Screenshot
Tambahkan screenshot di bawah ini (folder `screenshots/`):
- Halaman katalog
- Badge jumlah keranjang
- Halaman keranjang + total harga
- Light Mode & Dark Mode
- SnackBar setelah checkout
