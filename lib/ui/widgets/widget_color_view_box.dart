import 'package:fcolors/controller/controller_color.dart';
import 'package:flutter/material.dart';

class WidgetColorViewBox extends StatelessWidget {
  const WidgetColorViewBox({super.key, required this.hex});
  final String hex;

  @override
  Widget build(BuildContext context) {
    final Color color = ControllerColor.of(context).color;
    return Stack(
      children: [
        Container(
          height: 80,
          width: 80,
          decoration: BoxDecoration(
            color: color,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade100,
                spreadRadius: 5,
                blurRadius: 10,
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Text(
            hex,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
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
