import 'package:fcolors/ui/widgets/input_widgets/widget_rgb_input.dart';
import 'package:flutter/material.dart';

enum InputType { rgb, argbHex, rgbHex, hsv }

class WidgetCustomColorInput extends StatefulWidget {
  const WidgetCustomColorInput({super.key});

  @override
  State<WidgetCustomColorInput> createState() => _WidgetState();
}

class _WidgetState extends State<WidgetCustomColorInput> {
  InputType _inputType = InputType.rgb;

  set inputType(InputType type) => setState(() {
    _inputType = type;
  });

  @override
  Widget build(context) {
    return switch (_inputType) {
      InputType.rgb => WidgetRgbInput(),
      InputType.argbHex => Text(''),
      InputType.rgbHex => Text(''),
      InputType.hsv => Text(''),
    };
  }
}
