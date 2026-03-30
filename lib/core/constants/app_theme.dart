import 'package:flutter/material.dart';

class AppTheme {
  // Spacing System (8pt grid)
  static const double spacingSm = 8.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;

  // Border Radius
  static const double radiusCard = 24.0; // 20-28
  static const double radiusButton = 18.0; // 16-20
  static const double radiusPill = 999.0;

  // Shadows (soft, not material heavy)
  static final List<BoxShadow> softShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.05),
      blurRadius: 20.0,
      offset: const Offset(0, 8),
    ),
  ];
}
