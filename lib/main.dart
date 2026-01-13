import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/core/theme.dart';
import 'package:fcolors/ui/pages/page_home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(context) {
    return ControllerColor(
      MaterialApp(
        // darkTheme: AppTheme.darkModeTheme,
        theme: AppTheme.lightModeData.copyWith(
          appBarTheme: AppBarThemeData().copyWith(
            backgroundColor: AppTheme.colorScheme.primary,
            foregroundColor: AppTheme.colorScheme.onPrimary,
          ),
          bottomNavigationBarTheme: BottomNavigationBarThemeData().copyWith(
            backgroundColor: AppTheme.colorScheme.primary,
            selectedItemColor: AppTheme.colorScheme.onPrimary,
            unselectedItemColor: AppTheme.colorScheme.onPrimary.withAlpha(150),
          ),
        ),
        title: 'FColors',
        home: PageHome(),
      ),
    );
  }
}
