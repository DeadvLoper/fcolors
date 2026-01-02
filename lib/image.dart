import 'dart:io';
import 'dart:math';

import 'package:image/image.dart' as image_metadata;

void main() async {
  final image_metadata.Image image = image_metadata.Image(
    height: 32,
    width: 32,
  );

  int i = 0;

  for (var pixel in image) {
    pixel
      ..r = (pixel.x / 32) * 255 % 255
      ..g = (pixel.y / 32) * 255 % 255;
  }

  print('number of pixels: $i\n${image.bitsPerChannel}');
  final File pngImage = File('scr.png');
  await pngImage.writeAsBytes(image_metadata.encodePng(image));
}
