import 'dart:math' as math;

import 'package:fcolors/ui/widgets/buttons/button_color_value.dart';
import 'package:fcolors/ui/widgets/buttons/button_copy_value.dart';
import 'package:flutter/material.dart';

class WidgetColorSquare extends StatefulWidget {
  const WidgetColorSquare({super.key, required this.onColorChanged});
  final void Function(Color selectedColor) onColorChanged;

  @override
  State<WidgetColorSquare> createState() => _WidgetColorSquareState();
}

class _WidgetColorSquareState extends State<WidgetColorSquare> {
  Color color = Color(0xffff0000);

  void changeColor({double? a, double? r, double? g, double? b}) {
    setState(() {
      color = Color.fromARGB(
        (a ?? color.a * 255).toInt(),
        (r ?? color.r * 255).toInt(),
        (g ?? color.g * 255).toInt(),
        (b ?? color.b * 255).toInt(),
      );
    });
  }

  Function get onColorChanged => widget.onColorChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: 600, maxWidth: 800),
      child: SizedBox(
        child: Row(
          children: [
            SizedBox(
              width: 300,
              height: 500,
              // child: WidgetColorPallete(
              //   startColor: color,
              //   endC
              //olor: Colors.black,
              // ),
              child: CustomPaint(painter: Canvas(baseColor: color)),
            ),
            Container(
              color: Colors.transparent,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          width: 400,
                          height: 60,
                          decoration: BoxDecoration(
                            border: Border.all(),
                            gradient: LinearGradient(
                              colors: [
                                Colors.red,
                                Colors.orange,
                                Colors.yellow,
                                Colors.green,
                                Colors.cyan,
                                Colors.blue,
                                Colors.purple,
                                Colors.red,
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Container(
                          constraints: BoxConstraints(
                            minHeight: 130,
                            minWidth: 200,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(),
                            gradient: LinearGradient(
                              colors: [color, Colors.black],
                              begin: Alignment.topRight,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Flexible(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          constraints: BoxConstraints(
                            minHeight: 50,
                            minWidth: 50,
                            maxWidth: 100,
                            maxHeight: 100,
                          ),
                          decoration: BoxDecoration(
                            color: color,
                            border: Border.all(
                              width: 1,
                              color: Colors.grey[800]!,
                            ),
                          ),
                        ),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: 250,
                                maxHeight: 50,
                              ),
                              child: ButtonCopyValue(
                                lable:
                                    '#${color.toARGB32().toRadixString(16).toUpperCase().padLeft(8, '0')}',
                                value: color.toARGB32().toRadixString(16),
                              ),
                            ),
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: 350,
                                maxHeight: 50,
                              ),
                              child: ButtonCopyValue(
                                lable:
                                    'R:${(color.r * 255).toInt()} G:${(color.g * 255).toInt()} B:${(color.b * 255).toInt()} A:${(color.a * 255).toInt()}',
                                value: color.toARGB32().toRadixString(16),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  Row(
                    children: [
                      Text(
                        'R',
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                      const SizedBox(width: 5),
                      ButtonColorValue(
                        onColorValueChanged: (r) {
                          changeColor(r: r.toDouble());
                        },
                        colorValue: (color.r * 255).toInt(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Green
                  Row(
                    children: [
                      Text(
                        'G',
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                      const SizedBox(width: 5),
                      ButtonColorValue(
                        onColorValueChanged: (g) {
                          changeColor(g: g.toDouble());
                        },
                        colorValue: (color.g * 255).toInt(),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),
                  // Blue
                  Row(
                    children: [
                      Text(
                        'B',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                      const SizedBox(width: 5),
                      ButtonColorValue(
                        onColorValueChanged: (b) {
                          changeColor(b: b.toDouble());
                        },
                        colorValue: (color.b * 255).toInt(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Alpha
                  Row(
                    children: [
                      Text(
                        'A',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                      const SizedBox(width: 5),
                      ButtonColorValue(
                        onColorValueChanged: (a) {
                          changeColor(a: a.toDouble());
                        },
                        colorValue: (color.a * 255).toInt(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

double angleToRadians(double angle, {bool inverse = false}) {
  final double radians = angle * (math.pi / 180);
  return inverse ? -radians : radians;
}

class Canvas extends CustomPainter {
  Canvas({required this.baseColor});
  final Color baseColor;

  @override
  void paint(canvas, size) {}

  @override
  bool shouldRepaint(old) {
    return true;
  }

  @override
  bool? hitTest(Offset position) {
    return true;
  }
}
