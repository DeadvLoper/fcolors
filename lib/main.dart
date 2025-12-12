import 'package:fcolors/ui/pages/page_color_wheel.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      title: 'Fcolors',

      // home: Scaffold(body: Center(child: Text('Fcolors'))),
      home: PageColorWheel(),
    ),
  );
}
