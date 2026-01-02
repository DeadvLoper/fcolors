import 'package:fcolors/ui/widgets/widget_hue_bar.dart';
import 'package:fcolors/ui/widgets/widget_saturation_box.dart';
import 'package:fcolors/utils/extensions.dart';
import 'package:flutter/material.dart';

class ControllerColor extends StatefulWidget {
  const ControllerColor(this.child, {super.key});
  final Widget child;

  @override
  State<ControllerColor> createState() => ControllerColorState();

  static ControllerColorState of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<Controller>()!.state;
  }
}

class ControllerColorState extends State<ControllerColor> {
  Widget get child => widget.child;

  /// Color alpha between 0-1
  double _alpha = 1;

  /// Color saturation between 0-1
  double _saturation = 1;

  /// Color value between 0-1
  double _value = 1;

  /// HSV to Color with saturation and
  /// value maxed out to get the pure
  /// color
  Color get fullHueColor => hsvColor.withSaturation(1).withValue(1).toColor();

  /// Color with modified value and
  /// saturation
  Color get color => hsvColor
      .withAlpha(_alpha)
      .withSaturation(_saturation)
      .withValue(_value)
      .toColor();

  Color get complimentaryColor {
    final HSVColor hsv = HSVColor.fromColor(fullHueColor);
    return HSVColor.fromColor(
      color,
    ).withHue(((hsv.hue + 180) - 360).abs()).toColor();
  }

  List<Color> get tones => <Color>[color, Colors.grey].generatePalette();
  List<Color> get tints => <Color>[color, Colors.white].generatePalette();
  List<Color> get shades => <Color>[color, Colors.black].generatePalette();

  HSVColor hsvColor = HSVColor.fromAHSV(1, 0, 0, 0);
  void updateColorFromOffset(Offset offset) {
    final double yPos = offset.dy;
    final double ratio = yPos / maxOffsetY;

    /// turn the y-pos value to a hue degree on the hue color wheel
    double hue = ratio * 360;

    setState(() {
      hsvColor = HSVColor.fromAHSV(
        1,
        roundTo(hue.floorToDouble(), 360, 0),
        _saturation,
        _value,
      );
    });
  }

  void updateColorValueAndSaturation(Offset offset) {
    final double x = roundTo(offset.dx, maxWidthSatValBox, 0);
    final double y = roundTo(offset.dy, maxHeightSatValBox, 0);

    final double value = (y - maxHeightSatValBox).abs() / maxHeightSatValBox;
    final double saturation = x / maxWidthSatValBox;

    _value = roundTo(value * 1, 1, 0);
    _saturation = roundTo(saturation * 1, 1, 0);
    setState(() {});
  }

  void updateOpacityWithOffset(Offset offset) {
    final double dy = offset.dy;

    final double ratio = ((dy / 256) * 255) - 255;

    _alpha = hsvColor.withAlpha(roundTo(((ratio / 255) * 1).abs(), 1, 0)).alpha;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Controller(state: this, child: child);
  }
}

class Controller extends InheritedWidget {
  final ControllerColorState state;
  const Controller({required super.child, required this.state, super.key});

  @override
  bool updateShouldNotify(Controller oldWidget) {
    return true;
  }
}

double roundTo(double n, double max, double min) {
  if (n > max) return max;
  if (n < min) return min;
  return n;
}
