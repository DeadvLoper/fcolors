import 'dart:math';

import 'package:fcolors/models/f_color_model.dart';

class FHSVColor {
  final double hue;
  final double saturation;
  final double value;

  const FHSVColor({
    required this.hue,
    required this.saturation,
    required this.value,
  });

  /// return a modified version of this, if all arguments are null then
  /// this is returned
  FHSVColor withHSV({double? h, double? s, double? v}) {
    return FHSVColor(
      hue: h ?? hue,
      saturation: s ?? saturation,
      value: v ?? value,
    );
  }

  static FHSVColor fromRGB(double r, double g, double b) {
    /// Normalize r,g,b
    double normalR = r / 255.0;
    double normalG = g / 255.0;
    double normalB = b / 255.0;

    double max_ = 0;
    double min_ = 0;
    int index;
    if (normalR == normalG && normalG == normalB) {
      index = 0;
    } else if (normalR == max(normalR, max(normalG, normalB))) {
      index = 1;
      max_ = normalR;
      min_ = min(normalG, normalB);
    } else if (normalG == max(normalG, max(normalB, normalR))) {
      index = 2;
      max_ = normalG;
      min_ = min(normalR, normalB);
    } else {
      index = 3;
      max_ = normalB;
      min_ = min(normalR, normalG);
    }

    double hue = switch (index) {
      == 0 => 0.0,
      == 1 => 60.0 * ((normalG - normalB) / (max_ - min_)),
      == 2 => 60.0 * (2 + (normalB - normalR) / (max_ - min_)),
      == 3 => 60.0 * (4 + (normalR - normalG) / (max_ - min_)),
      _ => 0,
    };

    if (hue < 0) hue += 360;

    double saturation = index == 0 ? 0 : (max_ - min_) / max_;
    double value = max_;

    return FHSVColor(hue: hue, saturation: saturation, value: value);
  }

  FColor toColor() {
    // Range of the rgb values
    final double rgbRange = saturation * value;
    final double maxRgb = value;
    final double minRgb = value - rgbRange;
    final double huePos = hue / 60;
    final double positiveLinearGradient = huePos % 1;
    final double negativeLinearGradient = 1 - (huePos % 1);

    final (num, num, num) rgb = switch (huePos) {
      < 1 => (maxRgb, (positiveLinearGradient * rgbRange) + minRgb, minRgb),
      < 2 => ((negativeLinearGradient * rgbRange) + minRgb, maxRgb, minRgb),
      < 3 => (minRgb, maxRgb, (positiveLinearGradient * rgbRange) + minRgb),
      < 4 => (minRgb, (negativeLinearGradient * rgbRange) + minRgb, maxRgb),
      < 5 => ((positiveLinearGradient * rgbRange) + minRgb, minRgb, maxRgb),
      < 6 => (maxRgb, minRgb, (negativeLinearGradient * rgbRange) + minRgb),
      _ => (maxRgb, 0, minRgb),
    };

    int r = (rgb.$1.toDouble() * 255).round();
    int g = (rgb.$2.toDouble() * 255).round();
    int b = (rgb.$3.toDouble() * 255).round();

    int color = 0;

    // alpha/opacity to max
    color |= (255 << 24);
    color |= (r << 16);
    color |= (g << 8);
    color |= b;

    return FColor(color);
  }

  @override
  String toString() {
    return 'FHSV($hue,$saturation,$value)';
  }
}
