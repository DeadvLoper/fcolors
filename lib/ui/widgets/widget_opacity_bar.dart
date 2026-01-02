import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/ui/widgets/custom/paint_custom_slide_bar.dart';
import 'package:flutter/material.dart';

class WidgetOpacityBar extends StatefulWidget {
  const WidgetOpacityBar({super.key});

  @override
  State<WidgetOpacityBar> createState() => _OpacityBarState();
}

class _OpacityBarState extends State<WidgetOpacityBar> {
  Offset _offset = Offset.zero;

  @override
  Widget build(context) {
    final ControllerColorState state = ControllerColor.of(context);
    return SizedBox(
      height: 256,
      width: 32,
      child: GestureDetector(
        onTapUp: (details) {
          _offset = Offset(0, roundTo(details.localPosition.dy, 251, 0));
          state.updateOpacityWithOffset(details.localPosition);
        },
        onVerticalDragUpdate: (details) {
          _offset = Offset(0, roundTo(details.localPosition.dy, 251, 0));
          state.updateOpacityWithOffset(details.localPosition);
        },
        child: CustomPaint(
          painter: CustomPainterImpl(
            onHit: (pos) {},
            paints: (canvas, size) {
              canvas.drawRect(
                Offset.zero & Size(32, 256),
                Paint()
                  ..shader = LinearGradient(
                    colors: [state.fullHueColor, Colors.transparent],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ).createShader(Offset.zero & Size(32, 256)),
              );

              canvas.drawRect(
                Offset(0, _offset.dy) & Size(32, 5),
                Paint()
                  ..color = Colors.white
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 3,
              );
            },
            shouldRepaintCanvas: true,
          ),
        ),
      ),
    );
  }
}
