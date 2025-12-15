import 'package:flutter/material.dart';

/// App Color Palette
/// Design system colors with semantic naming
class AppColors {
  AppColors._();

  // Base Colors
  static const Color onyx = Color(0xFF010101);
  static const Color spaceCrayon = Color(0xFF2F2D2B);
  static const Color davysGrey = Color(0xFF464646);
  static const Color alabaster = Color(0xFFEBEBEB);
  static const Color cloudWhite = Color(0xFFFFFFFF);
  static const Color turkishOrange = Color(0xFFFF6134);
  static const Color lightPurple = Color(0xFF646470);
  static const Color blueish = Color(0xFF211F26);
  static const Color blueDark = Color(0xFF151419);
  static const Color darkGrey = Color(0xFF1E1E20);
  static const Color fadeWhite = Color(0xFFFCF3EC);
  static const Color purple = Color(0xFF7F80E4);
  static const Color green = Color(0xFF84B035);
  static const Color red = Color(0xFFDE5550);
  static const Color cyan = Color(0xFF53BAD6);
  static const Color lightNavyBlue = Color(0xFF30303B);

  // Semantic Color Assignments
  static const Color background = onyx;
  static const Color surface = darkGrey;
  static const Color primaryText = cloudWhite;

  // White variants
  static const Color white = Color(0xFFFFFFFF);
  static const Color pureBlack = Color(0xFF000000);
  static const Color white10 = Color(0x1AFFFFFF); // 10% white
  static const Color white20 = Color(0x33FFFFFF); // 20% white
  static const Color white50 = Color(0x80FFFFFF); // 50% white
  static const Color white70 = Color(0xB3FFFFFF); // 70% white

  // UI Element Colors
  static const Color navButton = Color(0xFF1E1E1E);
  static const Color darkGreyCard = Color(0xFF1A1A1A);
  static const Color sheetBg = Color(0xFFF5F5F5);
  static const Color greyText = Color(0xFF9E9E9E);

  // Status Colors
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color errorRed = Color(0xFFE53935);

  // Category Colors
  static const Color catRed = Color(0xFFE53935);
  static const Color catOrange = Color(0xFFFF6134);
  static const Color catAmber = Color(0xFFFFB300);
  static const Color catLightGreen = Color(0xFF8BC34A);
  static const Color catGrey = Color(0xFF9E9E9E);
  static const Color catBlue = Color(0xFF2196F3);
  static const Color catPurple = Color(0xFF9C27B0);
}
