import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../routes/app_routes.dart';

/// Ikon keranjang dengan badge dinamis (angka beranimasi "pop").
/// Hanya widget ini yang rebuild saat keranjang berubah (bukan seluruh katalog).
class CartBadge extends StatelessWidget {
  const CartBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        return IconButton(
          tooltip: 'Keranjang',
          onPressed: () => Navigator.of(context).pushNamed(AppRoutes.cart),
          icon: Badge(
            isLabelVisible: cart.totalItems > 0,
            label: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, animation) => ScaleTransition(
                scale: CurvedAnimation(
                  parent: animation,
                  curve: Curves.elasticOut,
                ),
                child: child,
              ),
              child: Text(
                '${cart.totalItems}',
                key: ValueKey<int>(cart.totalItems),
              ),
            ),
            child: const Icon(Icons.shopping_cart_rounded),
          ),
        );
      },
    );
  }
}
