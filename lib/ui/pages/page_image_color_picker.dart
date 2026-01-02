import 'dart:io';
import 'dart:math';
import 'package:fcolors/ui/widgets/custom/paint_custom_slide_bar.dart';
import 'package:fcolors/ui/widgets/widget_color_view_box.dart';
import 'package:fcolors/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as image_data;

class PageImageColorPicker extends StatefulWidget {
  const PageImageColorPicker({super.key});

  @override
  State<PageImageColorPicker> createState() => _ImageColorPickerState();
}

class _ImageColorPickerState extends State<PageImageColorPicker> {
  Size get _size => MediaQuery.of(context).size;
  Offset _offset = Offset.zero;
  Offset _colorBoxOffset = Offset.zero;

  void _updateColorBoxOffset(Offset offset) {
    if (_colorBoxOffset == offset) return;

    _colorBoxOffset = offset;
    setState(() {});
  }

  image_data.Image? image;
  Future<void> _loadImage() async {
    image = image_data.decodePng(
      await File('assets/images/scr.png').readAsBytes(),
    );
  }

  image_data.Pixel pixel = image_data.Pixel.undefined;
  Future<void> _getPixelAt(DragUpdateDetails details) async {
    try {
      if (image == null) return;
      final Offset offset = details.localPosition;
      _offset = Offset(offset.dx, offset.dy);

      final (int, int) coordinates = _toLocalCoordinates(
        _offset.dx,
        _offset.dy,
        image: image!,
      );

      if (_offset.dx.toInt() == pixel.x && _offset.dy.toInt() == pixel.y) {
        return;
      }

      final image_data.Pixel pixelAtPos = image!.getPixel(
        coordinates.$1,
        coordinates.$2,
      );

      pixel = pixelAtPos;

      setState(() {});
    } catch (_) {}
  }

  @override
  void initState() {
    _loadImage();
    super.initState();
  }

  @override
  Widget build(context) {
    return Scaffold(
      body: Center(
        child: Stack(
          children: [
            GestureDetector(
              onHorizontalDragUpdate: (details) => _getPixelAt(details),
              onVerticalDragUpdate: (details) => _getPixelAt(details),
              onTapUp: (details) => _getPixelAt(
                DragUpdateDetails(
                  globalPosition: details.globalPosition,
                  localPosition: details.localPosition,
                ),
              ),
              child: Image.asset(
                'assets/images/scr.png',
                height: _size.height,
                width: _size.width,
                fit: BoxFit.fill,
              ),
            ),
            CustomPaint(
              painter: CustomPainterImpl(
                paints: (canvas, size) {
                  canvas.drawRect(
                    _offset & const Size(10, 10),
                    Paint()..strokeCap = StrokeCap.round,
                  );
                },
                shouldRepaintCanvas: true,
              ),
            ),
            Positioned(
              top: _colorBoxOffset.dy,
              left: _colorBoxOffset.dx,
              child: GestureDetector(
                onHorizontalDragUpdate: (details) =>
                    _updateColorBoxOffset(details.globalPosition),
                onVerticalDragUpdate: (details) =>
                    _updateColorBoxOffset(details.globalPosition),
                onTapUp: (details) =>
                    _updateColorBoxOffset(details.globalPosition),
                child: WidgetColorViewBox(color: pixel.toMaterialColor()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Convert x and y coordinates of the local pos to those
  /// of the image
  (int, int) _toLocalCoordinates(
    double x,
    double y, {
    required image_data.Image image,
  }) {
    return (
      ((x / _size.width) * image.width).toInt(),
      ((y / _size.height) * image.height).toInt(),
    );
  }
}
