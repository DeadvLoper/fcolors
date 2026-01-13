import 'package:flutter/material.dart';

class WidgetColorViewBox extends StatelessWidget {
  const WidgetColorViewBox({super.key, required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      width: 80,
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: Colors.white),
      ),
    );
  }
}
