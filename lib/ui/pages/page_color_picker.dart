import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/models/f_color_model.dart';
import 'package:fcolors/ui/widgets/widget_color_values_bar.dart';
import 'package:fcolors/ui/widgets/widget_color_view_box.dart';
import 'package:fcolors/ui/widgets/widget_custom_color_input.dart';
import 'package:fcolors/ui/widgets/widget_hue_bar.dart';
import 'package:fcolors/ui/widgets/widget_multi_child_scroll_box.dart';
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
                child: _buildColorViewAndInfo(),
              ),
              SizedBox(
                height: _size.height * .30,
                child: WidgetMultiChildScrollBox(
                  correspondingLabels: ['Shades', 'Tints', 'Tones', 'Text'],
                  children: [
                    _buildGrid(state.color.shades),
                    _buildGrid(state.color.tints),
                    _buildGrid(state.color.tones),
                    _buildTextVisualizer(state),
                  ],
                ),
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

  Widget _buildColorViewAndInfo() {
    return Container(
      padding: EdgeInsets.all(8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          WidgetColorViewBox(color: ControllerColor.of(context).color),
          const SizedBox(width: 5),
          Column(
            children: [
               WidgetColorValuesBar(color: ControllerColor.of(context).color,),
              TextButton(
                onPressed: () {
                  showModalBottomSheet(
                    showDragHandle: true,
                    context: context,
                    builder: (__) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: WidgetCustomColorInput(),
                      );
                    },
                  );
                },
                child: Text('Input Custom'),
              ),
            ],
          ),
        ],
      ),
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
          child: GestureDetector(
            onTap: () {
              ControllerColor.of(context).color = FColor(colors[i].toARGB32());
            },
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: colors[i],
                shape: BoxShape.circle,
              ),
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
      ),
    );
  }
}
