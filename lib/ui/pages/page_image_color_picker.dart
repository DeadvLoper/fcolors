import 'dart:typed_data';
import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/models/f_color_model.dart';
import 'package:fcolors/ui/widgets/custom/paint_custom_painter_impl.dart';
import 'package:fcolors/ui/widgets/widget_color_view_box.dart';
import 'package:fcolors/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as image_data;

import 'package:flutter/services.dart' show PlatformAssetBundle;

class PageImageColorPicker extends StatefulWidget {
  const PageImageColorPicker({super.key});

  @override
  State<PageImageColorPicker> createState() => _ImageColorPickerState();
}

class _ImageColorPickerState extends State<PageImageColorPicker> {
  Size get _size => MediaQuery.of(context).size;
  Size get size => Size(_size.width, _size.height * .7);
  Offset _offset = Offset.zero;
  Offset _colorBoxOffset = Offset.zero;

  void _updateColorBoxOffset(Offset offset) {
    if (_colorBoxOffset == offset) return;
    setState(() {
      _colorBoxOffset = offset;
    });
  }

  image_data.Image? image;
  Future<void> _loadImage() async {
    final Uint8List bytes = (await PlatformAssetBundle().load(
      'assets/images/scr.png',
    )).buffer.asUint8List();
    image = image_data.decodePng(bytes);
  }

  image_data.Pixel pixel = image_data.Pixel.undefined;
  Future<void> _getPixelAt(DragUpdateDetails details) async {
    try {
      if (image == null) return;

      final Offset localPosition = details.localPosition;

      final double wRatio = roundTo(localPosition.dx / size.width, 1, 0);
      final double hRatio = roundTo(localPosition.dy / size.height, 1, 0);

      final image_data.Pixel pixelAtPos = image!.getPixel(
        (wRatio * image!.width).toInt(),
        (hRatio * image!.height).toInt(),
      );

      pixel = pixelAtPos;

      ControllerColor.of(context).setColor = FColor(
        pixel.toMaterialColor().toARGB32(),
      );

      // Update the position of the picker
      if (hRatio == 1 || wRatio == 1 || hRatio == 0 || wRatio == 0) return;
      _offset = Offset(
        localPosition.dx == 0 ? 0 : localPosition.dx - 5,
        localPosition.dy == 0 ? 0 : localPosition.dy - 5,
      );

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
        child: SizedBox(
          height: size.height,
          width: size.width,
          child: LayoutBuilder(
            builder: (_, ize) {
              return Stack(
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
                      height: size.height,
                      width: size.width,
                      fit: BoxFit.fill,
                    ),
                  ),
                  CustomPaint(
                    painter: CustomPainterImpl(
                      paints: (canvas, size) {
                        canvas.drawRect(
                          _offset & const Size(10, 10),
                          Paint()
                            ..strokeCap = StrokeCap.round
                            ..style = PaintingStyle.stroke
                            ..strokeWidth = 3
                            ..color = Colors.white,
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
                      child: WidgetColorViewBox(
                        color: ControllerColor.of(context).color,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
