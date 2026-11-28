import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// AppBar dengan latar gradient yang mengikuti mode terang/gelap.
class GradientAppBar extends StatelessWidget implements PreferredSizeWidget {
  const GradientAppBar({super.key, required this.title, this.actions});

  final String title;
  final List<Widget>? actions;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    return AppBar(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
      actions: actions,
      flexibleSpace: DecoratedBox(
        decoration: BoxDecoration(
          gradient: AppTheme.headerGradient(brightness),
        ),
      ),
    );
  }
}
