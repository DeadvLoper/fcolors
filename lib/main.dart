import 'package:fcolors/controller/controller_app.dart';
import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/controller/controller_image_color_picker.dart';
import 'package:fcolors/core/theme.dart';
import 'package:fcolors/ui/pages/page_home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    ControllerApp(
      child: ControllerImageColorPicker(child: ControllerColor(const App())),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ControllerApp.of(context).themeMode == ThemeMode.dark
          ? AppTheme.darkModeTheme
          : AppTheme.lightModeData,
      title: 'FColors',
      home: PageHome(),
    );
  }
}
