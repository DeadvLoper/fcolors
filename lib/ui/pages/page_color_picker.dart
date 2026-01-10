import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/ui/widgets/button_expandable.dart';
import 'package:fcolors/ui/widgets/widget_color_values_bar.dart';
import 'package:fcolors/ui/widgets/widget_color_view_box.dart';
import 'package:fcolors/ui/widgets/widget_hue_bar.dart';
import 'package:fcolors/ui/widgets/widget_opacity_bar.dart';
import 'package:fcolors/ui/widgets/widget_saturation_box.dart';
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
                height: _size.height * .30,
                child: _buildColorOptions(state),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildColorHueAndSaturationWidget() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [WidgetSaturationBox(), WidgetHueBar(), WidgetOpacityBar()],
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
          WidgetColorViewBox(color: state.color),
          const SizedBox(width: 5),
          WidgetColorValuesBar(),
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
          childToShow: _buildGrid(state.color.shades),
        ),
        ButtonExpandable(
          title: 'Tints',
          childToShow: _buildGrid(state.color.tints),
        ),
        ButtonExpandable(
          title: 'Tones',
          childToShow: _buildGrid(state.color.tones),
        ),
        ButtonExpandable(
          title: 'Complimentary',
          childToShow: UnconstrainedBox(
            child: Container(
              width: 80,
              height: 80,
              constraints: BoxConstraints(maxHeight: 80, minHeight: 80),
              decoration: BoxDecoration(
                color: state.color.complimentaryColor,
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
                  '#${state.color.complimentaryColor.toARGB32().toRadixString(16).substring(2)}',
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
            decoration: BoxDecoration(color: colors[i], shape: BoxShape.circle),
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
          BoxShadow(
            color: state.color.complimentaryColor,
            offset: Offset(-3, -3),
          ),
        ],
      ),
    );
  }
}
