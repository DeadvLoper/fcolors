/* 
  This Class is created in order to re-implement most of the conversion 
  algorithms provided by the framework and add experimental features
  that are not available by defult.

  It is made sure that the accuracy of the conversion algorithms be as high as possible, though error/inaccuracy could appear.
*/

import 'package:fcolors/utils/enum_color_models.dart';
import 'package:fcolors/utils/extensions.dart';
import 'package:flutter/material.dart';

class FColor extends Color {
  const FColor(super.value);

  HSVColor get hsvColor => HSVColor.fromColor(
    Color.fromARGB(a.toInt(), r.toInt(), g.toInt(), b.toInt()),
  );

  Color get fullHueColor => hsvColor.withSaturation(1).withValue(1).toColor();

  Color get complimentaryColor {
    final HSVColor hsv = HSVColor.fromColor(fullHueColor);
    return HSVColor.fromColor(
      this,
    ).withHue(((hsv.hue + 180) - 360).abs()).toColor();
  }

  List<Color> get tones => <Color>[this, Colors.grey].generatePalette();
  List<Color> get tints => <Color>[this, Colors.white].generatePalette();
  List<Color> get shades => <Color>[this, Colors.black].generatePalette();

  FColor withHSV(double? h, double? s, double? v) {
    if (h == null && s == null && v == null) this;

    if (h != null && (h > 360 || h < 0)) return this;
    if (s != null && (s > 1 || s < 0)) return this;
    if (v != null && (v > 1 || v < 0)) return this;

    return FColor(toARGB32());
  }

  static FColor fromRGB(int r, int g, int b) {
    int hex = 0;
    // set alpha/opacity full by default
    hex = ((hex >> 24) | 255) << 24;
    // set red value
    hex = ((hex >> 16) | r) << 16;
    // set green value
    hex = ((hex >> 08) | g) << 08;
    // set blue value
    hex = hex | b;

    return FColor(hex);
  }

  /// Color from hue, saturation, and value.
  static FColor fromHSV(double hue, double saturation, double value) {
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
      _ => (0, 0, 0),
    };

    int r = (rgb.$1.toDouble() * 255).round();
    int g = (rgb.$2.toDouble() * 255).round();
    int b = (rgb.$3.toDouble() * 255).round();

    int hex = 0;
    hex = hex | (0xFF << 24);
    hex = hex | (r << 16);
    hex = hex | (g << 8);
    hex = hex | b;

    return FColor(hex);
  }

  static FColor fromHSL(double hue, double saturation, double lighting) {
    /// To be implemented
    return FColor(0xFFFFFFFF);
  }

  static FColor fromCMYK(
    double cyan,
    double magneta,
    double yellow,
    double key,
  ) {
    /// To be implemented
    return FColor(0xFFFFFFFF);
  }

  String toRGBString() {
    return "RGB(${(r * 255).toInt().toString().padLeft(3, '0')},${(g * 255).toInt().toString().padLeft(3, '0')},${(b * 255).toInt().toString().padLeft(3, '0')})";
  }

  String toRGBAString() {
    return "RGBA(${(r * 255).toInt().toString().padLeft(3, '0')},${(g * 255).toInt().toString().padLeft(3, '0')},${(b * 255).toInt().toString().padLeft(3, '0')},${(a * 255).toInt().toString().padLeft(3, '0')})";
  }

  String toHSLString() {
    /// To be implemented
    return "HSL()";
  }

  String toHSVString() {
    /// To be implemented
    return "HSV()";
  }

  String toCMYKString() {
    /// To be implemented
    return "CMYK()";
  }

  String toRGBHEXString() {
    return "#${toARGB32().toRadixString(16).substring(2).toString().padLeft(6, '0')}"
        .toUpperCase();
  }

  String toARGBHEXString() {
    return "#${toARGB32().toRadixString(16).toString().padLeft(8, '0')}"
        .toUpperCase();
  }

  String toStringFromModel(ColorModels colorModel) {
    switch (colorModel) {
      case ColorModels.rgb:
        return toRGBString();
      case ColorModels.hsl:
        return toHSLString();
      case ColorModels.hsv:
        return toHSVString();
      case ColorModels.cmyk:
        return toCMYKString();
      case ColorModels.rgbHex:
        return toRGBHEXString();
      case ColorModels.argbHex:
        return toARGBHEXString();
    }
  }
}
