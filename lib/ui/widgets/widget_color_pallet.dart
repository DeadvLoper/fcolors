import 'package:fcolors/utils/extensions.dart';
import 'package:flutter/material.dart';

class WidgetColorPallete extends StatefulWidget {
  const WidgetColorPallete({
    super.key,
    required this.startColor,
    required this.endColor,
  });

  final Color startColor;
  final Color endColor;

  @override
  State<WidgetColorPallete> createState() => _WidgetColorPalleteState();
}

class _WidgetColorPalleteState extends State<WidgetColorPallete> {
  List<Color> _pallete = <Color>[];

  Color get startColor => widget.startColor;
  Color get endColor => widget.endColor;

  @override
  void initState() {
    super.initState();
    _pallete = <Color>[startColor, endColor].generatePalette();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, size) {
        return GridView.builder(
          itemCount: _pallete.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: (size.maxWidth / 100).toInt(),
            childAspectRatio: 1,
            mainAxisExtent: 100,
          ),
          itemBuilder: (_, i) {
            return Container(height: 100, width: 100, color: _pallete[i]);
          },
        );
      },
    );
  }
}
