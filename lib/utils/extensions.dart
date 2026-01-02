import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;

extension Pallete on List<Color> {
  /// Generate a list of colors between two colors
  List<Color> generatePalette({int distance = 10}) {
    if (isEmpty || length < 2 || distance < 1) return [];
    final List<Color> palette = [];
    final Color startColor = first;
    final Color endColor = last;

    for (int i = 0; i < distance; i++) {
      final newRed = startColor.r + (endColor.r - startColor.r) * i / distance;
      final double newGreen =
          startColor.g + (endColor.g - startColor.g) * i / distance;
      final double newBlue =
          startColor.b + (endColor.b - startColor.b) * i / distance;

      palette.add(
        Color.fromRGBO(
          (newRed * 255).toInt(),
          (newGreen * 255).toInt(),
          (newBlue * 255).toInt(),
          1,
        ),
      );
    }
    return palette;
  }
}

extension PixelToColor on img.Pixel {
  Color toMaterialColor() {
    final img.Pixel pixel = current;
    return Color.fromARGB(
      pixel.a.toInt(),
      pixel.r.toInt(),
      pixel.g.toInt(),
      pixel.b.toInt(),
    );
  }
}
