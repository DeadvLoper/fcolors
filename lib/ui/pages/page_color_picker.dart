import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/ui/widgets/button_expandable.dart';
import 'package:fcolors/ui/widgets/widget_color_values_bar.dart';
import 'package:fcolors/ui/widgets/widget_color_view_box.dart';
import 'package:fcolors/ui/widgets/widget_hue_bar.dart';
import 'package:fcolors/ui/widgets/widget_saturation_box.dart';
import 'package:fcolors/utils/color_spaces.dart';
import 'package:flutter/material.dart';

class PageColorPicker extends StatefulWidget {
  const PageColorPicker({super.key});

  @override
  State<PageColorPicker> createState() => _PageState();
}

class _PageState extends State<PageColorPicker> {
  Size get _size => MediaQuery.of(context).size;

  @override
  Widget build(context) {
    final ControllerColorState state = ControllerColor.of(context);
    return Scaffold(
      appBar: AppBar(title: Text('Color Inspector')),
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: _size.height * .3,
                child: _buildColorHueAndSaturationWidget(),
              ),
              SizedBox(
                height: _size.height * .15,
                child: _buildColorViewAndInfo(state),
              ),
              SizedBox(
                height: _size.height * .40,
                child: _buildColorOptions(state),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildColorHueAndSaturationWidget() {
    return Row(
      children: [
        WidgetSaturationBox(
          onColorChanged: (newColor) {
            ControllerColor.of(context).color = newColor;
          },
        ),
        const SizedBox(width: 5),
        const WidgetHueBar(),
      ],
    );
  }

  Widget _buildColorViewAndInfo(ControllerColorState state) {
    return Container(
      decoration: BoxDecoration(),
      padding: EdgeInsets.all(8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          WidgetColorViewBox(
            hex:
                "#${state.color.toARGB32().toRadixString(16).substring(2).toUpperCase()}",
          ),
          const SizedBox(width: 5),
          Column(
            children: [
              WidgetColorValuesBar(
                colorSpace: RGB(
                  r: state.color.r * 255,
                  g: state.color.g * 255,
                  b: state.color.b * 255,
                ),
              ),
              const SizedBox(height: 5),
              WidgetColorValuesBar(
                colorSpace: HSV(
                  h: ControllerColor.of(context).hsvColor.hue,
                  s: ControllerColor.of(context).hsvColor.saturation,
                  v: ControllerColor.of(context).hsvColor.value,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildColorOptions(ControllerColorState state) {
    return ListView(
      children: [
        ButtonExpandable(
          title: 'Visualize',
          childToShow: Center(child: _buildTextVisualizer(state)),
        ),
        ButtonExpandable(
          title: 'Shades',
          childToShow: _buildGrid(state.shades),
        ),
        ButtonExpandable(title: 'Tints', childToShow: _buildGrid(state.tints)),
        ButtonExpandable(title: 'Tones', childToShow: _buildGrid(state.tones)),
        ButtonExpandable(
          title: 'Complimentary',
          childToShow: UnconstrainedBox(
            child: Container(
              width: 80,
              height: 80,
              constraints: BoxConstraints(maxHeight: 80, minHeight: 80),
              decoration: BoxDecoration(
                color: state.complimentaryColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 4,
                    spreadRadius: 4,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  '#${state.complimentaryColor.toARGB32().toRadixString(16).substring(2)}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      BoxShadow(
                        color: Colors.black,
                        spreadRadius: 12,
                        blurRadius: 12,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGrid(List<Color> colors) {
    return GridView.builder(
      itemCount: colors.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: (_size.width / 60).floor(),
        mainAxisExtent: 60,
      ),
      itemBuilder: (_, i) {
        return Padding(
          padding: const EdgeInsets.all(4.0),
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: colors[i],
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.blueGrey.shade100.withAlpha(160),
                  spreadRadius: 1,
                  blurRadius: 5,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTextVisualizer(ControllerColorState state) {
    return Text(
      'Hello, World',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: state.color,
        fontSize: 60,
        fontWeight: FontWeight.bold,

        shadows: [
          BoxShadow(color: state.complimentaryColor, offset: Offset(-3, -3)),
        ],
      ),
    );
  }
}
