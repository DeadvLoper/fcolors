import 'package:fcolors/controller/controller_color.dart';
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
      child: _buildRow(),
    );
  }

  BoxDecoration _buildDecoration() {
    return BoxDecoration(
      color: Colors.grey[800],
      borderRadius: BorderRadius.circular(5),
      boxShadow: [
        BoxShadow(color: Colors.grey, offset: Offset(-1, -1), blurRadius: 1),
      ],
    );
  }

  Row _buildRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [..._buildChildren(), _buildEditButton()],
    );
  }

  List<Widget> _buildChildren() {
    return [];
  }

  Widget _buildChild() {
    return Container(
      margin: EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        border: Border.all(),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: EdgeInsets.all(4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
           'd', 
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 5),
        ],
      ),
    );
  }

  Widget _decoratedText(String text) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(color: Colors.grey[900]!, spreadRadius: 5, blurRadius: 13),
        ],
      ),
      child: Text(text, style: TextStyle(color: Colors.white)),
    );
  }

  Widget _buildEditButton() {
    return GestureDetector(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Icon(Icons.edit, color: Colors.white),
      ),
    );
  }
}
