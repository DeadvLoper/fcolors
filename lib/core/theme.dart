import 'package:flutter/material.dart';

class AppTheme {
  static final ColorScheme colorScheme = ColorScheme.fromSeed(
    seedColor: Color(0xFFABFBFF),
  );
  static final ThemeData lightModeData = ThemeData.light().copyWith(
    colorScheme: colorScheme,
    appBarTheme: _appBarThemeData,
    bottomNavigationBarTheme: _barThemeData,
  );

  static final ThemeData darkModeTheme = ThemeData.dark().copyWith(
    colorScheme: colorScheme,
    appBarTheme: _appBarThemeData,
    bottomNavigationBarTheme: _barThemeData,
  );

  static final AppBarThemeData _appBarThemeData = AppBarThemeData().copyWith(
    backgroundColor: AppTheme.colorScheme.primary,
    foregroundColor: AppTheme.colorScheme.onPrimary,
  );
  static final BottomNavigationBarThemeData _barThemeData =
      BottomNavigationBarThemeData().copyWith(
        backgroundColor: AppTheme.colorScheme.primary,
        selectedItemColor: AppTheme.colorScheme.onPrimary,
        unselectedItemColor: AppTheme.colorScheme.onPrimary.withAlpha(150),
      );
}
