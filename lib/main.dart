import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/ui/pages/page_color_picker.dart';
import 'package:fcolors/ui/pages/page_image_color_picker.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      title: 'Fcolors',
      // home: ControllerColor(PageColorPicker()),
      home: PageImageColorPicker(),
    ),
  );
}
