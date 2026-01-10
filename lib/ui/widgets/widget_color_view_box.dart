import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/models/f_color_model.dart';
import 'package:fcolors/utils/enum_color_models.dart';
import 'package:flutter/material.dart';

class WidgetColorViewBox extends StatelessWidget {
  const WidgetColorViewBox({super.key, required this.color});
  final FColor color;

  @override
  Widget build(BuildContext context) {
    final ColorModels colorModel = ControllerColor.of(context).colorModel;
    final String colorCode = switch (colorModel) {
      ColorModels.rgb => color.toRGBString(),
      ColorModels.cmyk => '',
      ColorModels.rgbHex => color.toRGBHEXString(),
      ColorModels.argbHex => color.toARGBHEXString(),
      ColorModels.hsl => '',
      ColorModels.hsv => '',
    };
    return Column(
      children: [
        Container(
          height: 80,
          width: 80,
          decoration: BoxDecoration(
            color: color,
            border: Border.all(color: Colors.white),
          ),
        ),
        SizedBox(
            width: 80,
            child: Text(
              colorCode,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 10,
                shadows: [
                  BoxShadow(
                    color: Colors.black,
                    spreadRadius: 3,
                    blurRadius: 3,
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
        ),
      ],
    );
  }
}
