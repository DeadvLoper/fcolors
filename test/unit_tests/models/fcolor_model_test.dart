import 'package:fcolors/models/f_color_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('tests fcolor model', () {
    test('tests fcolor from rgb method', () {
      final FColor color = FColor.fromRGB(255, 255, 255);
      expect(color.value, 0xFFFFFFFF);
    });
  });
}
