import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/models/f_color_model.dart';
import 'package:flutter/material.dart';
import 'package:fcolors/utils/enum_color_models.dart';

class WidgetColorValuesBar extends StatefulWidget {
  const WidgetColorValuesBar({super.key});

  @override
  State<StatefulWidget> createState() => _ColorValuesBarState();
}

class _ColorValuesBarState extends State<WidgetColorValuesBar> {
  Size get _size => MediaQuery.of(context).size;

  @override
  Widget build(context) {
    return Container(
      decoration: _buildDecoration(),
      padding: EdgeInsets.only(left: 5, top: 5, right: 0, bottom: 5),
      child: _buildChild(),
    );
  }

  BoxDecoration _buildDecoration() {
    return BoxDecoration(
      color: Colors.grey[800],
      borderRadius: BorderRadius.circular(5),
    );
  }

  Widget _buildChild() {
    final ControllerColorState state = ControllerColor.of(context);
    return Container(
      width: 180,
      margin: EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        border: Border.all(),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: EdgeInsets.all(4),
      child: _decoratedText(state.color.toStringFromModel(state.colorModel)),
    );
  }

  Widget _decoratedText(String text) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(color: Colors.grey[900]!, spreadRadius: 5, blurRadius: 13),
        ],
      ),
      child: Text(
        text,
        style: TextStyle(color: Colors.white),
        textAlign: TextAlign.center,
      ),
    );
  }

  // Widget _buildEditButton() {
  //   return GestureDetector(
  //     child: Padding(
  //       padding: const EdgeInsets.all(8.0),
  //       child: Icon(Icons.edit, color: Colors.white),
  //     ),
  //   );
  // }
}
