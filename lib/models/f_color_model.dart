import 'package:fcolors/utils/enum_color_models.dart';
import 'package:flutter/material.dart';

class FColor extends Color {
  const FColor(super.value);

  static FColor fromRGB(int red, int green, int blue) {
    int hex = 0;
    // set alpha/opacity full by default
    hex = ((hex >> 24) | 255) << 24;
    // set red value
    hex = ((hex >> 16) | red) << 16;
    // set green value
    hex = ((hex >> 8) | green) << 8;
    // set blue value
    hex = ((hex >> 0) | blue) << 0;

    return FColor(hex);
  }

  /// Color from hue, saturation, and value.
  static FColor fromHSV(double hue) {
    /// To be implemented
    return FColor(0xFFFFFFFF);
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
    return "RGB($r,$g,$b)";
  }

  String toRGBAString() {
    return "RGBA($r,$g,$b,$a)";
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

  String toARGBHEXString() {
    return "#${toARGB32().toRadixString(16)}";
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
      case ColorModels.hex:
        return toARGBHEXString();
    }
  }
}
