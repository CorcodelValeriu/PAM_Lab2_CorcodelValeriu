import 'package:flutter/material.dart';

class AppTheme {
  static const seed = Color(0xFF0E7C74);
  static ThemeData build(ThemeData base) {
    return base.copyWith(
      appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
      scaffoldBackgroundColor: const Color(0xFFF7F8FA),
      chipTheme: base.chipTheme.copyWith(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      cardTheme: base.cardTheme.copyWith(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 0.6,
      ),
    );
  }
}
