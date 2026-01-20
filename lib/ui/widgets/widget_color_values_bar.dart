import 'package:fcolors/controller/controller_app.dart';
import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/models/f_color_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;

class WidgetColorValuesBar extends StatefulWidget {
  const WidgetColorValuesBar({required this.color, super.key});
  final FColor color;

  @override
  State<StatefulWidget> createState() => _ColorValuesBarState();
}

class _ColorValuesBarState extends State<WidgetColorValuesBar> {
  Size get _size => MediaQuery.of(context).size;

  ThemeData get theme => Theme.of(context);

  FColor get color => widget.color;

  @override
  Widget build(context) {
    return _buildChild();
  }

  Widget _buildChild() {
    final ControllerColorState state = ControllerColor.of(context);
    final String string = color.toStringFromModel(state.colorModel);
    return Container(
      width: _size.width * .7,
      height: 40,
      decoration: BoxDecoration(
        border: Border.all(width: 2, color: theme.colorScheme.primary),
        borderRadius: BorderRadius.circular(5),
      ),
      padding: EdgeInsets.only(left: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            string,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: ControllerApp.of(context).themeMode == ThemeMode.dark
                  ? theme.colorScheme.onSecondary
                  : theme.colorScheme.secondary,
            ),
          ),
          TextButton.icon(
            label: Text('copy'),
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
          ),
        ],
      ),
    );
  }
}
