import 'package:fcolors/models/f_color_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('tests fcolor model', () {
    test('tests fcolor from rgb method', () {
      final FColor color = FColor.fromRGB(255, 255, 255);
      expect(color.toARGB32(), 0xFFFFFFFF);
    });

    test('tests hsv to rgb method', () {
      final FColor red = FColor.fromHSV(0, 1, 1);
      final FColor green = FColor.fromHSV(120, 1, 1);
      final FColor blue = FColor.fromHSV(240, 1, 1);
      final FColor yellow = FColor.fromHSV(60, 1, 1);
      final FColor cyan = FColor.fromHSV(180, 1, 1);
      final FColor magneta = FColor.fromHSV(300, 1, 1);
      // Black is value at 0
      final FColor black = FColor.fromHSV(0, 1, 0);
      // White is saturation at 0
      final FColor white = FColor.fromHSV(0, 0, 1);

      expect(red.toARGBHEXString(), '#FFFF0000');
      expect(green.toARGBHEXString(), '#FF00FF00');
      expect(blue.toARGBHEXString(), '#FF0000FF');
      expect(yellow.toARGBHEXString(), '#FFFFFF00');
      expect(cyan.toARGBHEXString(), '#FF00FFFF');
      expect(magneta.toARGBHEXString(), '#FFFF00FF');
      expect(white.toARGBHEXString(), '#FFFFFFFF');
      expect(black.toARGBHEXString(), '#FF000000');
    });
  });
}
