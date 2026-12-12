import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppTheme {
  AppTheme._();

  static final ThemeData dark = ThemeData(
    fontFamily: 'Janna',
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.black,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.gold,
      surface: AppColors.black,
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.gold),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: 'Janna',
        color: AppColors.gold,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
      iconTheme: IconThemeData(color: AppColors.gold),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.gold,
      selectedItemColor: AppColors.white,
      unselectedItemColor: AppColors.black,
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: true,
      showUnselectedLabels: false,
    ),
    textTheme: const TextTheme(
      titleLarge: TextStyle(color: AppColors.gold, fontSize: 24, fontWeight: FontWeight.w700),
      titleMedium: TextStyle(color: AppColors.gold, fontSize: 20, fontWeight: FontWeight.w600),
      bodyMedium: TextStyle(color: AppColors.gold, fontSize: 16),
      bodySmall: TextStyle(color: AppColors.white, fontSize: 14),
    ),
  );
}
