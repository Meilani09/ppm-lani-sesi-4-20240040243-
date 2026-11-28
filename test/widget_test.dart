import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:tugas_sesi_4/main.dart';
import 'package:tugas_sesi_4/models/book.dart';
import 'package:tugas_sesi_4/providers/cart_provider.dart';
import 'package:tugas_sesi_4/providers/theme_provider.dart';

Widget _app() => MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const NusaBookstoreApp(),
    );

void main() {
  test('CartProvider menghitung total item dan harga', () {
    final cart = CartProvider();
    cart.addItem(sampleBooks[0]);
    cart.addItem(sampleBooks[0]);
    cart.addItem(sampleBooks[1]);
    expect(cart.totalItems, 3);
    expect(cart.totalPrice, 85000 * 2 + 95000);

    cart.removeItem(sampleBooks[0].id);
    expect(cart.totalItems, 2);

    cart.clearCart();
    expect(cart.isEmpty, true);
  });

  test('ThemeProvider toggle', () {
    final theme = ThemeProvider();
    expect(theme.isDark, false);
    theme.toggleTheme();
    expect(theme.isDark, true);
  });

  testWidgets('Tambah buku -> badge muncul', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    expect(find.byType(Badge), findsOneWidget);
    await tester.tap(find.text('Tambah ke Keranjang').first);
    await tester.pumpAndSettle();
    expect(find.text('Di keranjang: 1'), findsOneWidget);
  });
}
