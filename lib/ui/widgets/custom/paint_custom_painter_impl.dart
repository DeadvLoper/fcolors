import 'dart:ui';

import 'package:flutter/material.dart' hide Image;

class CustomPainterImpl extends CustomPainter {
  const CustomPainterImpl({
    required this.paints,
    required this.shouldRepaintCanvas,
    this.onHit,
  });
  final void Function(Canvas, Size) paints;
  final void Function(Offset)? onHit;
  final bool shouldRepaintCanvas;

  @override
  void paint(Canvas canvas, Size size) => paints(canvas, size);

  @override
  bool shouldRepaint(CustomPainterImpl oldState) => shouldRepaintCanvas;

  @override
  bool? hitTest(Offset position) {
    onHit == null ? () {} : onHit!(position);
    return true;
  }
}

Future<Image> loadAssetImage(String key) async {
  final ImmutableBuffer imageBuffer = await ImmutableBuffer.fromAsset(key);
  final ImageDescriptor imageDescriptor = await ImageDescriptor.encoded(
    imageBuffer,
  );
  final Codec imageCodec = await imageDescriptor.instantiateCodec();
  final FrameInfo imageFrame = await imageCodec.getNextFrame();

  return imageFrame.image;
}
