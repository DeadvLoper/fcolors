/* 
  This Class is created in order to re-implement most of the conversion 
  algorithms provided by the framework and add experimental features
  that are not available by defult.
*/

import 'package:fcolors/models/sub_color_models.dart';
import 'package:fcolors/utils/enum_color_models.dart';
import 'package:fcolors/utils/extensions.dart';
import 'package:flutter/material.dart';

class FColor extends Color {
  const FColor(super.value);

  FHSVColor get hsvColor => FHSVColor.fromRGB(r * 255, g * 255, b * 255);

  Color get hueWithMaxSaturationAndValue =>
      hsvColor.withHSV(s: 1, v: 1).toColor();

  Color get complimentaryColor {
    return FHSVColor(
      hue: ((hsvColor.hue + 180) - 360).abs(),
      saturation: hsvColor.saturation,
      value: hsvColor.value,
    ).toColor();
  }

  List<Color> get tones => <Color>[this, Colors.grey].generatePalette();
  List<Color> get tints => <Color>[this, Colors.white].generatePalette();
  List<Color> get shades => <Color>[this, Colors.black].generatePalette();

  FColor withHSV({double? h, double? s, double? v}) {
    if (h == null && s == null && v == null) this;

    if (h != null && (h > 360 || h < 0)) return this;
    if (s != null && (s > 1 || s < 0)) return this;
    if (v != null && (v > 1 || v < 0)) return this;

    return fromHSV(
      FHSVColor(
        hue: h ?? hsvColor.hue,
        saturation: s ?? hsvColor.saturation,
        value: v ?? hsvColor.value,
      ),
    );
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

  static FColor fromHSV(FHSVColor hsv) {
    return FHSVColor(
      hue: hsv.hue,
      saturation: hsv.saturation,
      value: hsv.value,
    ).toColor();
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
    return "HSV(${hsvColor.hue.toStringAsFixed(0).padLeft(3, '0')}%,${hsvColor.saturation.toStringAsFixed(1).padLeft(3, '0')},${hsvColor.value.toStringAsFixed(1).padLeft(3, '0')})";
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
