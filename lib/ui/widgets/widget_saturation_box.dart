import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/models/sub_color_models.dart';
import 'package:fcolors/ui/widgets/custom/paint_custom_painter_impl.dart';
import 'package:flutter/material.dart' hide Image;

const double maxHeightSatValBox = 256;
const double maxWidthSatValBox = 256;

class WidgetSaturationBox extends StatefulWidget {
  const WidgetSaturationBox({super.key});

  @override
  State<WidgetSaturationBox> createState() => _WidgetSaturationBoxState();
}

class _WidgetSaturationBoxState extends State<WidgetSaturationBox> {
  Offset _offset = Offset(maxWidthSatValBox, 0);

  void _updatePosition(Offset offset) {
    _offset = offset;
    ControllerColor.of(context).updateColorValueAndSaturation(offset);
  }

  @override
  Widget build(BuildContext context) {
    final ControllerColorState state = ControllerColor.of(context);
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
                color: FHSVColor(
                  hue: state.hue,
                  saturation: 1,
                  value: 1,
                ).toColor(),
                image: const DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(
                    'assets/images/saturation_value_gradient.png',
                  ),
                ),
              ),
            ),
          ),
          CustomPaint(
            painter: CustomPainterImpl(
              paints: (canvas, size) {
                canvas.drawRect(
                  Offset(
                        roundTo(_offset.dx, 246, 0),
                        roundTo(_offset.dy, 246, 0),
                      ) &
                      Size(10, 10),
                  Paint()
                    ..style = PaintingStyle.stroke
                    ..color = Colors.white
                    ..strokeWidth = 3,
                );
              },
              shouldRepaintCanvas: true,
            ),
          ),
        ],
      ),
    );
  }
}
