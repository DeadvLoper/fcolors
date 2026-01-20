import 'package:fcolors/models/sub_color_models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('tests sub color models', () {
    test('tests FHSVColor model.toColor method', () {
      final FHSVColor red = FHSVColor(hue: 0, saturation: 1, value: 1);
      final FHSVColor green = FHSVColor(hue: 120, saturation: 1, value: 1);
      final FHSVColor blue = FHSVColor(hue: 240, saturation: 1, value: 1);
      final FHSVColor yellow = FHSVColor(hue: 60, saturation: 1, value: 1);
      final FHSVColor cyan = FHSVColor(hue: 180, saturation: 1, value: 1);
      final FHSVColor magneta = FHSVColor(hue: 300, saturation: 1, value: 1);
      // Black is value at 0
      final FHSVColor black = FHSVColor(hue: 0, saturation: 1, value: 0);
      // White is saturation at 0
      final FHSVColor white = FHSVColor(hue: 0, saturation: 0, value: 1);
      final FHSVColor red2 = FHSVColor(hue: 360, saturation: 1, value: 1);

      expect(red.toColor().toARGB32(), 0xFFFF0000);
      expect(green.toColor().toARGB32(), 0xFF00FF00);
      expect(blue.toColor().toARGB32(), 0xFF0000FF);
      expect(yellow.toColor().toARGB32(), 0xFFFFFF00);
      expect(cyan.toColor().toARGB32(), 0xFF00FFFF);
      expect(magneta.toColor().toARGB32(), 0xFFFF00FF);
      expect(white.toColor().toARGB32(), 0xFFFFFFFF);
      expect(black.toColor().toARGB32(), 0xFF000000);
      expect(red2.toColor().toARGB32(), 0xFFFF0000);
    });
    test('tests FHSVColor model.fromRGB method', () {
      final FHSVColor red = FHSVColor.fromRGB(255, 0, 0);
      final FHSVColor green = FHSVColor.fromRGB(0, 255, 0);

      expect(red.hue, 0);
      expect(red.saturation, 1);
      expect(red.value, 1);
      expect(green.hue, 120);
      expect(green.saturation, 1);
      expect(green.value, 1);
    });
  });
}
