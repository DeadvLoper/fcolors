import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/utils/enum_color_models.dart';
import 'package:flutter/material.dart';

class WidgetColorViewBox extends StatelessWidget {
  const WidgetColorViewBox({super.key});

  @override
  Widget build(BuildContext context) {
    final ControllerColorState state = ControllerColor.of(context);
    final String colorCode = switch (state.colorModel) {
      ColorModels.rgb => state.color.toRGBString(),
      ColorModels.cmyk => state.color.toCMYKString(),
      ColorModels.rgbHex => state.color.toRGBHEXString(),
      ColorModels.argbHex => state.color.toARGBHEXString(),
      ColorModels.hsl => state.color.toHSLString(),
      ColorModels.hsv => state.color.toHSVString(),
    };
    return Column(
      children: [
        Container(
          height: 80,
          width: 80,
          decoration: BoxDecoration(
            color: state.color,
            border: Border.all(color: Colors.white),
          ),
        ),
        SizedBox(
          width: 120,
          child: Text(
            colorCode,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 10,
              shadows: [
                BoxShadow(color: Colors.black, spreadRadius: 3, blurRadius: 3),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
