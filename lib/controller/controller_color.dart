import 'package:fcolors/ui/widgets/widget_hue_bar.dart';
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

  void set() {
    setState(() {});
  }

  Color get color => hsvColor.toColor();
  Color get complimentaryColor {
    final HSVColor hsv = HSVColor.fromColor(color);
    return HSVColor.fromColor(
      color,
    ).withHue(((hsv.hue + 180) - 360).abs()).toColor();
  }

  List<Color> get tones => [color, Colors.grey].generatePalette();
  List<Color> get tints => [color, Colors.white].generatePalette();
  List<Color> get shades => [color, Colors.black].generatePalette();

  set color(Color newColor) {
    setState(() {
      hsvColor = HSVColor.fromColor(newColor);
    });
  }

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
        1,
        1,
      );
    });
  }

  @override
  void initState() {
    set();
    super.initState();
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
