import 'package:fcolors/controller/controller_color.dart';
import 'package:flutter/material.dart' hide Image;

const double maxHeightSatValBox = 256;
const double maxWidthSatValBox = 256;

class WidgetSaturationBox extends StatefulWidget {
  const WidgetSaturationBox({super.key});

  @override
  State<WidgetSaturationBox> createState() => _WidgetSaturationBoxState();
}

class _WidgetSaturationBoxState extends State<WidgetSaturationBox> {
  Offset _offset = Offset.zero;

  void _updatePosition(Offset offset) {
    _offset = offset;
    ControllerColor.of(context).updateColorValueAndSaturation(offset);
  }

  @override
  void initState() {
    /// Set default values so saturation
    /// and value are max by default
    _offset = Offset(maxWidthSatValBox, maxHeightSatValBox);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final ControllerColorState state = ControllerColor.of(context);
    print(state.color.fullHueColor);
    return SizedBox(
      height: 256,
      width: 256,
      child: Stack(
        children: [
          GestureDetector(
            onTapUp: (details) {
              _updatePosition(details.localPosition);
            },
            onVerticalDragUpdate: (details) {
              _updatePosition(details.localPosition);
            },
            onHorizontalDragUpdate: (details) {
              _updatePosition(details.localPosition);
            },
            child: Container(
              width: 256,
              height: 256,
              decoration: BoxDecoration(
                color: state.color.fullHueColor,
                image: const DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(
                    'assets/images/saturation_value_gradient.png',
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: roundTo(_offset.dy, 246, 0),
            left: roundTo(_offset.dx, 246, 0),
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey,
                    blurRadius: 10,
                    spreadRadius: 0,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
