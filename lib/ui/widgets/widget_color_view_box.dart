import 'package:fcolors/controller/controller_color.dart';
import 'package:flutter/material.dart';

class WidgetColorViewBox extends StatelessWidget {
  const WidgetColorViewBox({super.key, required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 80,
          width: 80,
          decoration: BoxDecoration(
            color: color,
            border: Border.all(color: Colors.white),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Text(
            "#${color.toARGB32().toRadixString(16).toUpperCase()}",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
              shadows: [
                BoxShadow(color: Colors.black, spreadRadius: 3, blurRadius: 3),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
