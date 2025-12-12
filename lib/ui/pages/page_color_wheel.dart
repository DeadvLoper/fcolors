import 'package:fcolors/ui/widgets/widget_color_square.dart';
import 'package:flutter/material.dart';

class PageColorWheel extends StatefulWidget {
  const PageColorWheel({super.key});

  @override
  State<PageColorWheel> createState() => _PageState();
}

class _PageState extends State<PageColorWheel> {
  @override
  Widget build(context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 50, 50, 50),
      appBar: AppBar(title: Text('Color Inspector')),
      body: Center(
        child: Column(
          children: [
            LayoutBuilder(
              builder: (_, size) {
                return WidgetColorSquare(onColorChanged: (color) {});
              },
            ),
          ],
        ),
      ),
    );
  }
}
