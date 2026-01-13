import 'package:flutter/material.dart';

class AppTheme {
  static final ColorScheme colorScheme = ColorScheme.fromSeed(
    seedColor: Color(0xFFABFBFF),
  );
  static final ThemeData lightModeData = ThemeData.light().copyWith(
    colorScheme: colorScheme,
  );

  static final ThemeData darkModeTheme = ThemeData.dark().copyWith(
    colorScheme: colorScheme,
  );
}
