import 'dart:typed_data';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as image_data;

class PageImageColorPicker extends StatefulWidget {
  const PageImageColorPicker({super.key});

  @override
  State<PageImageColorPicker> createState() => _ImageColorPickerState();
}

class _ImageColorPickerState extends State<PageImageColorPicker> {
  image_data.Image? image;
  image_data.Pixel pixel = image_data.Pixel.undefined;
  Future<image_data.Image> _loadImage() async {
    final ImmutableBuffer buffer = await ImmutableBuffer.fromAsset(
      'assets/images/scr.png',
    );
    final ImageDescriptor descriptor = await ImageDescriptor.encoded(buffer);
    final Codec code = await descriptor.instantiateCodec();
    final FrameInfo frame = await code.getNextFrame();

    return image_data.Image.fromBytes(
      width: frame.image.width,
      height: frame.image.height,
      bytes: (await frame.image.toByteData())!.buffer,
    );
  }

  Future<image_data.Pixel> _getPixelAt(int x, int y) async {
    try {
      final image_data.Image image = await _loadImage();
      image_data.Image.fromBytes(width: 32, height: 32, bytes: image.buffer);
      return image.getPixel(x, y);
    } catch (_) {
      return image_data.Pixel.undefined;
    }
  }

  void load() async {
    image = await _loadImage();
    setState(() {});
  }

  @override
  void initState() {
    load();
    super.initState();
  }

  @override
  Widget build(context) {
    return Scaffold(
      body: Center(
        child: Stack(
          children: [
            GestureDetector(
              onTapUp: (details) async {
                // pixel = await _getPixelAt(
                //   details.localPosition.dx.toInt(),
                //   details.localPosition.dy.toInt(),
                // );
                print(details.localPosition);
                setState(() {});
              },
              child: SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: image == null
                    ? Text(pixel.toString())
                    : Builder(
                        builder: (context) {
                          return Image.memory(
                            image_data.Image.fromBytes(
                              width: 32,
                              height: 32,
                              bytes: image!.buffer,
                            ).getBytes(),
                          );
                        },
                      ),
              ),
            ),
            Center(
              child: Container(
                color: Color.fromARGB(
                  pixel.a.round(),
                  pixel.r.round(),
                  pixel.g.round(),
                  pixel.b.round(),
                ),
                height: 50,
                width: 50,
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Text(
                pixel.toString(),
                style: TextStyle(color: Colors.white, fontSize: 18),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
