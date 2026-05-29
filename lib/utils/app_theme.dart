import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFFF5EFE6);
  static const Color primary = Color(0xFF8B6F47);
  static const Color primaryDark = Color(0xFF5C3D2E);
  static const Color secondary = Color(0xFFD4B896);
  static const Color cardBg = Color(0xFFEDE3D5);
  static const Color white = Colors.white;
  static const Color textDark = Color(0xFF3E2C1E);
  static const Color textGrey = Color(0xFF9E8C7A);
  static const Color border = Color(0xFFD4B896);
  static const Color star = Color(0xFFF4A623);
  static const Color divider = Color(0xFFE5D9C8);
}

class AppTextStyles {
  static const TextStyle heading1 = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: AppColors.textDark,
    fontFamily: 'Poppins',
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
    fontFamily: 'Poppins',
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
    fontFamily: 'Poppins',
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textDark,
    fontFamily: 'Poppins',
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textGrey,
    fontFamily: 'Poppins',
  );

  static const TextStyle price = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryDark,
    fontFamily: 'Poppins',
  );

  static const TextStyle button = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
    letterSpacing: 1.5,
    fontFamily: 'Poppins',
  );

  static const TextStyle label = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.textDark,
    fontFamily: 'Poppins',
  );
}