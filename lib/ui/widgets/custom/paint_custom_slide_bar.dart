import 'dart:ui';

import 'package:flutter/material.dart' hide Image;

class PaintCustomImage extends CustomPainter {
  final Offset thumbOffset;
  final Size thumbSize;
  final Image image;

  PaintCustomImage({
    required this.image,
    required this.thumbOffset,
    required this.thumbSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawImage(image, Offset.zero, Paint());

    final Rect rect = thumbOffset & thumbSize;
    canvas.drawRect(
      rect,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(PaintCustomImage oldState) {
    return thumbOffset != oldState.thumbOffset;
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
