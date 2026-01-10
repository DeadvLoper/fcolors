import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/ui/widgets/widget_color_view_box.dart';
import 'package:flutter/material.dart';

class WidgetColorDetailsBox extends StatelessWidget {
  const WidgetColorDetailsBox({super.key});

  @override
  Widget build(context) {
    final ControllerColorState state = ControllerColor.of(context);
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          WidgetColorViewBox(color: state.color),
          const SizedBox(width: 10),
          Column(children: [
            
          ]),
        ],
      ),
    );
  }
}
