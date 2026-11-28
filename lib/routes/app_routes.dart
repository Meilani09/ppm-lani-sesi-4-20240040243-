import 'package:flutter/material.dart';

import '../screens/cart_screen.dart';
import '../screens/catalog_screen.dart';

/// Named routes aplikasi + transisi halaman (fade + slide).
class AppRoutes {
  AppRoutes._();

  static const String catalog = '/';
  static const String cart = '/cart';

  static Route<void> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case cart:
        return _animated(const CartScreen(), settings);
      case catalog:
      default:
        return _animated(const BookCatalogScreen(), settings);
    }
  }

  static PageRouteBuilder<void> _animated(Widget page, RouteSettings settings) {
    return PageRouteBuilder<void>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 380),
      reverseTransitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.12, 0),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }
}
