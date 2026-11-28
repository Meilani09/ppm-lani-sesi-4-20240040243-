import 'package:flutter/foundation.dart';

import '../models/book.dart';

/// State manager keranjang belanja (lapisan logika bisnis).
class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  /// Daftar item (read-only agar UI tidak memodifikasi state secara langsung).
  List<CartItem> get items => List.unmodifiable(_items.values);

  bool get isEmpty => _items.isEmpty;

  /// Total seluruh jumlah buku yang dipilih.
  int get totalItems =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  /// Total harga belanja.
  int get totalPrice =>
      _items.values.fold(0, (sum, item) => sum + item.subtotal);

  int quantityOf(String bookId) => _items[bookId]?.quantity ?? 0;

  /// Tambah item baru, atau tambah kuantitas jika sudah ada.
  void addItem(Book book) {
    final existing = _items[book.id];
    if (existing != null) {
      existing.quantity++;
    } else {
      _items[book.id] = CartItem(book: book);
    }
    notifyListeners();
  }

  /// Kurangi kuantitas; hapus item jika kuantitas menjadi 0.
  void removeItem(String bookId) {
    final existing = _items[bookId];
    if (existing == null) return;

    if (existing.quantity > 1) {
      existing.quantity--;
    } else {
      _items.remove(bookId);
    }
    notifyListeners();
  }

  /// Kosongkan seluruh keranjang.
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}