import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:fcolors/controller/controller_color.dart';

class WidgetColorValuesBar extends StatefulWidget {
  const WidgetColorValuesBar({super.key});

  @override
  State<StatefulWidget> createState() => _ColorValuesBarState();
}

class _ColorValuesBarState extends State<WidgetColorValuesBar> {
  Size get _size => MediaQuery.of(context).size;

  @override
  Widget build(context) {
    return _buildChild();
  }

  Widget _buildChild() {
    final ControllerColorState state = ControllerColor.of(context);
    final String string = state.color.toStringFromModel(state.colorModel);
    return Container(
      width: _size.width * .7,
      height: 40,
      decoration: BoxDecoration(
        border: Border.all(width: 2),
        borderRadius: BorderRadius.circular(5),
      ),
      padding: EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(string, style: TextStyle(fontWeight: FontWeight.bold)),
          IconButton(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: string));
              if (!mounted) return;
              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Color String Copied'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            icon: Icon(Icons.copy_outlined),
            tooltip: 'Copy',
          ),
        ],
      ),
    );
  }
}
