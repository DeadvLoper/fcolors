import 'dart:ui';

import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/ui/widgets/custom/paint_custom_slide_bar.dart';
import 'package:flutter/material.dart' hide Image;

const double hueBarHeight = 256;
const double hueBarWidth = 32;

/// min value considered to be the boundary of the hue bar
/// in the upward direction to prevent the thumb
/// drawn out of the the image
const int minOffsetY = 0;
// max value considered to be the boundary of the hue bar
// in the downward direction to prevent the thumb
// drawn out of the image
const int maxOffsetY = 256;

class WidgetHueBar extends StatefulWidget {
  const WidgetHueBar({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HueBarState();
  }
}

class _HueBarState extends State<WidgetHueBar> {
  Offset offset = Offset.zero;
  void _updateOffset(DragUpdateDetails details) {
    offset = Offset(details.localPosition.dx, details.localPosition.dy);
    setState(() {});

    ControllerColor.of(context).updateColorFromOffset(offset);
  }

  Image? image;
  void _loadImage() async {
    image = await loadAssetImage('assets/images/hue_gradient.png');
    setState(() {});
  }

  @override
  void initState() {
    _loadImage();
    super.initState();
  }

  @override
  Widget build(context) {
    return SizedBox(
      height: 256,
      width: 32,
      child: GestureDetector(
        onTapUp: (details) {
          _updateOffset(
            DragUpdateDetails(
              globalPosition: details.globalPosition,
              localPosition: details.localPosition,
            ),
          );
        },
        onTapDown: (details) {
          _updateOffset(
            DragUpdateDetails(
              globalPosition: details.localPosition,
              localPosition: details.localPosition,
            ),
          );
        },
        onVerticalDragUpdate: (details) {
          _updateOffset(details);
        },
        child: CustomPaint(
          painter: image == null
              ? null
              : PaintCustomImage(
                  backgroundHueBarImage: image!,
                  thumbOffset: Offset(0, roundTo(offset.dy, 251, 0)),
                  thumbSize: Size(32, 5),
                ),
        ),
      ),
    );
  }
}
