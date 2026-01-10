import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/core/theme.dart';
import 'package:fcolors/ui/pages/page_home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      darkTheme: AppTheme.darkModeTheme,
      theme: AppTheme.lightModeData,
      title: 'Fcolors',
      home: const ControllerColor(PageHome()),
    ),
  );
}
