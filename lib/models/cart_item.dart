import 'book.dart';

class CartItem {
  CartItem({required this.book, this.quantity = 1});

  final Book book;
  int quantity;

  int get subtotal => book.price * quantity;
}
