import 'package:fcolors/controller/controller_image_color_picker.dart';
import 'package:fcolors/ui/widgets/components/component_shimmer.dart';
import 'package:flutter/material.dart';

import 'package:fcolors/ui/widgets/custom/paint_custom_painter_impl.dart';
import 'package:fcolors/ui/widgets/widget_color_values_bar.dart';
import 'package:fcolors/ui/widgets/widget_color_view_box.dart';

class PageImageColorPicker extends StatefulWidget {
  const PageImageColorPicker({super.key});

  @override
  State<PageImageColorPicker> createState() => _ImageColorPickerState();
}

class _ImageColorPickerState extends State<PageImageColorPicker> {
  Size get screenSize => MediaQuery.of(context).size;
  Size get size => Size(screenSize.width, screenSize.height * .7);

  @override
  Widget build(context) {
    final ControllerState state = ControllerImageColorPicker.of(context);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              height: screenSize.height * .12,
              width: screenSize.width,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    WidgetColorViewBox(color: state.pickedColor),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        WidgetColorValuesBar(color: state.pickedColor),
                        TextButton.icon(
                          icon: Icon(Icons.close),
                          label: Text('Close Image'),
                          onPressed: state.reset,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              width: size.width,
              height: size.height,
              child: Builder(
                builder: (_) {
                  if (state.isLoading) {
                    return ComponentShimmer();
                  }
                  if (state.bytes == null) {
                    return _buildImagePickButtons(state);
                  }
                  return Stack(
                    children: [
                      GestureDetector(
                        onHorizontalDragUpdate: (details) =>
                            state.getPixelAt(details, size),
                        onVerticalDragUpdate: (details) =>
                            state.getPixelAt(details, size),
                        onTapUp: (details) => state.getPixelAt(
                          DragUpdateDetails(
                            globalPosition: details.globalPosition,
                            localPosition: details.localPosition,
                          ),
                          size,
                        ),
                        child: Image.memory(
                          state.bytes!,
                          fit: BoxFit.fill,
                          height: size.height,
                          width: size.width,
                        ),
                      ),
                      // CustomPaint for better smoother experience
                      CustomPaint(
                        painter: CustomPainterImpl(
                          paints: (canvas, __) {
                            canvas.drawCircle(
                              state.offset,
                              10,
                              Paint()
                                ..color = Colors.white
                                ..style = PaintingStyle.stroke
                                ..strokeWidth = 2,
                            );
                            canvas.drawCircle(
                              state.offset,
                              3,
                              Paint()
                                ..color = Colors.white
                                ..style = PaintingStyle.fill,
                            );
                          },
                          shouldRepaintCanvas: true,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePickButtons(ControllerState state) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: () async {
            state.bytes = await state.loadImageNetwork(context);
            if (state.bytes == null) return;

            setState(() {});
          },
          child: Text('Image Url'),
        ),
        const SizedBox(height: 5),
        Text('OR'),
        const SizedBox(height: 5),
        TextButton(
          onPressed: () async {
            state.bytes = await state.loadImageLocal();
            if (state.bytes == null) return;

            setState(() {});
          },
          child: Text('Local Image'),
        ),
      ],
    );
  }
}
