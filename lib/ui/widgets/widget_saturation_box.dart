import 'dart:ui';

import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/ui/widgets/custom/paint_custom_slide_bar.dart';
import 'package:fcolors/ui/widgets/widget_hue_bar.dart';
import 'package:flutter/material.dart' hide Image;

class WidgetSaturationBox extends StatefulWidget {
  const WidgetSaturationBox({super.key, required this.onColorChanged});
  final void Function(Color selectedColor) onColorChanged;

  @override
  State<WidgetSaturationBox> createState() => _WidgetSaturationBoxState();
}

class _WidgetSaturationBoxState extends State<WidgetSaturationBox> {
  Offset _offset = Offset.zero;

  Size get _screenDimensions => MediaQuery.of(context).size;
  double get _boxWidth => (_screenDimensions.width - (hueBarWidth - 21));

  Image? image;
  Future<void> _loadImage() async {
    image = await loadAssetImage('assets/images/saturation_value_gradient.png');
    setState(() {});
  }

  set offset(Offset offset) => setState(() {
    _offset = offset;
  });

  @override
  void initState() {
    _loadImage();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final Color color = ControllerColor.of(context).color;
    return GestureDetector(
      child: Container(
        constraints: BoxConstraints(maxHeight: 256),
        width: _boxWidth,
        decoration: BoxDecoration(
          color: color,
          border: Border.all(color: Colors.white),
        ),
        child: image == null
            ? Center(child: CircularProgressIndicator())
            : GestureDetector(
                onTapUp: (details) {
                  offset = details.localPosition;
                },
                child: CustomPaint(
                  painter: PaintCustomImage(
                    image: image!,
                    thumbOffset: _offset,
                    thumbSize: Size(15, 15),
                  ),
                ),
              ),
      ),
    );
  }
}
