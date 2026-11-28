import 'package:flutter/material.dart';

class Book {
  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.price,
    this.imageUrl = '',
    this.icon = Icons.menu_book_rounded,
    this.accent = const Color(0xFF6366F1),
  });

  final String id;
  final String title;
  final String author;
  final int price;

  /// URL gambar sampul (opsional). Jika kosong, dipakai [icon] sebagai placeholder.
  final String imageUrl;
  final IconData icon;

  /// Warna aksen sampul buku.
  final Color accent;
}

/// Item di keranjang: sebuah [Book] beserta kuantitasnya.
class CartItem {
  CartItem({required this.book, this.quantity = 1});

  final Book book;
  int quantity;

  int get subtotal => book.price * quantity;
}

/// Data contoh katalog NusaBookstore.
const List<Book> sampleBooks = [
  Book(
    id: 'b1',
    title: 'Flutter untuk Pemula',
    author: 'Nugraha, M.Kom',
    price: 85000,
    icon: Icons.phone_android_rounded,
    accent: Color(0xFF6366F1),
  ),
  Book(
    id: 'b2',
    title: 'Dart Programming Lanjutan',
    author: 'Yulhan Wahyudin, M.Kom',
    price: 95000,
    icon: Icons.code_rounded,
    accent: Color(0xFF14B8A6),
  ),
  Book(
    id: 'b3',
    title: 'Struktur Data & Algoritma',
    author: 'Tim Informatika UNP',
    price: 120000,
    icon: Icons.account_tree_rounded,
    accent: Color(0xFFF59E0B),
  ),
  Book(
    id: 'b4',
    title: 'Basis Data Modern',
    author: 'Dimas Pratama',
    price: 110000,
    icon: Icons.storage_rounded,
    accent: Color(0xFFEC4899),
  ),
  Book(
    id: 'b5',
    title: 'Rekayasa Perangkat Lunak',
    author: 'Siti Rahmawati',
    price: 99000,
    icon: Icons.engineering_rounded,
    accent: Color(0xFF3B82F6),
  ),
];

/// Format angka menjadi Rupiah, contoh: 85000 -> "Rp 85.000".
String formatRupiah(num value) {
  final digits = value.round().abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
    buffer.write(digits[i]);
  }
  final sign = value < 0 ? '-' : '';
  return '${sign}Rp $buffer';
}