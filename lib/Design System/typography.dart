import 'package:flutter/material.dart';

/// App Typography System
/// All text styles following the design system specifications
class AppTypography {
  AppTypography._();

  static const String _fontFamily = 'Helvetica Neue';

  // Display Styles
  static const TextStyle displayNumericals1 = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.bold,
    fontSize: 40,
    height: 22 / 40, // lineHeight / fontSize
    letterSpacing: 0.026 * 40, // 2.6% of fontSize
  );

  static const TextStyle display1 = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.bold,
    fontSize: 32,
    height: 22 / 32,
    letterSpacing: 0,
  );

  static const TextStyle display22 = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.bold,
    fontSize: 22,
    height: 22 / 22,
    letterSpacing: 0,
  );

  // Heading Styles
  static const TextStyle heading1 = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 26,
    height: 28 / 26,
    letterSpacing: 0.02 * 26, // 2% of fontSize
  );

  static const TextStyle heading2 = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 22,
    height: 22 / 22,
    letterSpacing: 0,
  );

  static const TextStyle heading3 = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 20,
    height: 22 / 20,
    letterSpacing: 0,
  );

  // Label Styles
  static const TextStyle label1 = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 16,
    height: 22 / 16,
    letterSpacing: 0.02 * 16, // 2% of fontSize
  );

  static const TextStyle label2 = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 14,
    height: 22 / 14,
    letterSpacing: 0,
  );

  static const TextStyle label3 = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 12,
    height: 22 / 12,
    letterSpacing: 0,
  );

  static const TextStyle label4 = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 10,
    height: 16 / 10,
    letterSpacing: 0,
  );

  // Navigation Text
  static const TextStyle navText = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 10,
    height: 22 / 10,
    letterSpacing: 0.05 * 10, // 5% of fontSize
  );

  // Body Styles
  static const TextStyle caption1 = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 22 / 14,
    letterSpacing: 0,
  );

  static const TextStyle paragraph = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    height: 22 / 16,
    letterSpacing: 0,
  );
}
