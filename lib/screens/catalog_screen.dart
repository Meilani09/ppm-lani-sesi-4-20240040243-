import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/book.dart';
import '../providers/cart_provider.dart';
import '../providers/theme_provider.dart';
import 'cart_screen.dart';

class BookCatalogScreen extends StatelessWidget {
  const BookCatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'NusaBookstore',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        flexibleSpace: const GradientAppBarBackground(),
        actions: [
          // Consumer: hanya ikon tema yang rebuild saat mode berganti.
          Consumer<ThemeProvider>(
            builder: (context, theme, child) {
              return IconButton(
                tooltip: theme.isDark ? 'Mode Terang' : 'Mode Gelap',
                onPressed: () => context.read<ThemeProvider>().toggleTheme(),
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 350),
                  transitionBuilder: (child, animation) => RotationTransition(
                    turns: Tween<double>(begin: 0.75, end: 1).animate(animation),
                    child: FadeTransition(opacity: animation, child: child),
                  ),
                  child: Icon(
                    theme.isDark
                        ? Icons.light_mode_rounded
                        : Icons.dark_mode_rounded,
                    key: ValueKey<bool>(theme.isDark),
                  ),
                ),
              );
            },
          ),
          const CartBadge(),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(bottom: 24),
        itemCount: sampleBooks.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return const FadeSlideIn(index: 0, child: _HeroBanner());
          }
          final book = sampleBooks[index - 1];
          return FadeSlideIn(index: index, child: BookCard(book: book));
        },
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF6B6B), Color(0xFFFFA24C)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF6B6B).withAlpha(80),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: const Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Temukan buku favoritmu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Belajar Flutter, Dart, dan Basis Data jadi lebih seru.',
                  style: TextStyle(color: Colors.white, fontSize: 13),
                ),
              ],
            ),
          ),
          SizedBox(width: 12),
          Icon(Icons.auto_stories_rounded, size: 52, color: Colors.white70),
        ],
      ),
    );
  }
}

class BookCard extends StatefulWidget {
  const BookCard({super.key, required this.book});

  final Book book;

  @override
  State<BookCard> createState() => _BookCardState();
}

class _BookCardState extends State<BookCard> {
  // Ephemeral state: hanya relevan untuk kartu ini, cukup memakai setState.
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final book = widget.book;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final accent = book.accent;

    // select: kartu hanya rebuild jika kuantitas BUKU INI yang berubah.
    final qty = context.select<CartProvider, int>(
      (cart) => cart.quantityOf(book.id),
    );
    final scale = _pressed ? 0.97 : (_hovered ? 1.015 : 1.0);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Listener(
        onPointerDown: (_) => setState(() => _pressed = true),
        onPointerUp: (_) => setState(() => _pressed = false),
        onPointerCancel: (_) => setState(() => _pressed = false),
        child: AnimatedScale(
          scale: scale,
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 72,
                        height: 96,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              accent,
                              Color.lerp(accent, Colors.black, 0.28)!,
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: accent.withAlpha(90),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Icon(book.icon, size: 38, color: Colors.white),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              book.title,
                              style: textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            Text(book.author, style: textTheme.bodyMedium),
                            const SizedBox(height: 8),
                            Text(
                              formatRupiah(book.price),
                              style: textTheme.titleMedium?.copyWith(
                                color: scheme.tertiary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            // Pil "Di keranjang" muncul/hilang dengan animasi.
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 250),
                              transitionBuilder: (child, animation) =>
                                  ScaleTransition(
                                scale: animation,
                                alignment: Alignment.centerLeft,
                                child: child,
                              ),
                              child: qty > 0
                                  ? _InCartPill(
                                      key: ValueKey<int>(qty),
                                      quantity: qty,
                                    )
                                  : const SizedBox.shrink(
                                      key: ValueKey<int>(0),
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      // read: hanya memanggil aksi, tidak perlu rebuild kartu.
                      onPressed: () =>
                          context.read<CartProvider>().addItem(book),
                      icon: const Icon(Icons.add_shopping_cart_rounded),
                      label: const Text('Tambah ke Keranjang'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InCartPill extends StatelessWidget {
  const _InCartPill({super.key, required this.quantity});

  final int quantity;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: scheme.secondary.withAlpha(36),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle_rounded, size: 14, color: scheme.secondary),
            const SizedBox(width: 4),
            Text(
              'Di keranjang: $quantity',
              style: TextStyle(
                color: scheme.secondary,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}