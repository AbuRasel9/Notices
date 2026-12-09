import 'package:flutter/material.dart';

/// Consistent 4pt spacing, sizing, and corner radius tokens.
abstract final class AppSpacing {
  static const double xxxs = 2;
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  // Radii
  static const double radiusXs = 6;
  static const double radiusSm = 10;
  static const double radiusMd = 14;
  static const double radiusLg = 16;
  static const double radiusPill = 999;

  // Common paddings
  static const EdgeInsets screenHorizontal = EdgeInsets.symmetric(
    horizontal: md,
  );
  static const EdgeInsets cardPadding = EdgeInsets.all(md);
  static const EdgeInsets chipPadding = EdgeInsets.symmetric(
    horizontal: sm,
    vertical: xs,
  );

  // Layout constraints
  static const double maxContentWidth = 680;
  static const double iconBoxSize = 42;
}
