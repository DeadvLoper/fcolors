import 'package:permission_handler/permission_handler.dart';
import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/models/f_color_model.dart';
import 'package:fcolors/utils/extensions.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as image_data;

class ControllerImageColorPicker extends StatefulWidget {
  const ControllerImageColorPicker({super.key, required this.child});
  final Widget child;

  @override
  State<ControllerImageColorPicker> createState() => ControllerState();

  static ControllerState of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<Controller>()!.state;
  }
}

class ControllerState extends State<ControllerImageColorPicker> {
  FColor _pickedColor = FColor(0xFF000000);
  Offset _offset = Offset.zero;
  bool _isLoading = false;

  Offset get offset => _offset;
  bool get isLoading => _isLoading;
  FColor get pickedColor => _pickedColor;

  Uint8List? _bytes;
  Uint8List? get bytes => _bytes;
  set bytes(Uint8List? bytes) => setState(() {
    _bytes = bytes;
  });

  void reset() {
    setState(() {
      _isLoading = false;
      _bytes = null;
      _pickedColor = FColor(0xFF000000);
    });
  }

  image_data.Image? _imageBinary;
  Future<Uint8List?> loadImageLocal() async {
    try {
      _isLoading = true;
      setState(() {});
      final Permission permission = Permission.storage;
      if (!(await permission.isGranted)) {
        final isDenied = await permission.request().isDenied;
        if (isDenied) return null;
      }

      final picker = await FilePickerIO().pickFiles(type: FileType.image);
      if (picker == null || picker.files.isEmpty) return null;

      _bytes = await picker.files.first.xFile.readAsBytes();
      _imageBinary = image_data.decodeImage(_bytes!);
      return _bytes;
    } catch (_) {
      return null;
    } finally {
      _isLoading = false;
      setState(() {});
    }
  }

  Future<Uint8List?> loadImageNetwork(BuildContext context) async {
    try {
      final String? url = await showModalBottomSheet<String>(
        context: context,
        builder: (__) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextField(
                  onSubmitted: (str) {
                    Navigator.of(context).pop(str);
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    label: Text('Image Url'),
                  ),
                ),
                const SizedBox(height: 15),
                ElevatedButton(onPressed: () {}, child: Text('Load')),
              ],
            ),
          );
        },
      );

      if (url == null) return null;
      setState(() {
        _isLoading = true;
      });

      final networkImage = await NetworkAssetBundle(Uri.parse(url)).load(url);

      _imageBinary = image_data.Image.from(
        image_data.decodeImage(networkImage.buffer.asUint8List())!,
      );
      return networkImage.buffer.asUint8List();
    } catch (_) {
      return null;
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> getPixelAt(DragUpdateDetails details, Size size) async {
    try {
      if (_imageBinary == null) return;

      final Offset localPosition = details.localPosition;

      final double wRatio = roundTo(localPosition.dx / size.width, 1, 0);
      final double hRatio = roundTo(localPosition.dy / size.height, 1, 0);

      final image_data.Pixel pixelAtPos = _imageBinary!.getPixel(
        (wRatio * _imageBinary!.width).toInt(),
        (hRatio * _imageBinary!.height).toInt(),
      );

      _pickedColor = FColor(pixelAtPos.toMaterialColor().toARGB32());

      // Update the position of the picker
      if (hRatio == 1 || wRatio == 1 || hRatio == 0 || wRatio == 0) return;
      _offset = Offset(localPosition.dx, localPosition.dy);

      setState(() {});
    } catch (_) {}
  }

  @override
  Widget build(context) {
    return Controller(state: this, child: widget.child);
  }
}

class Controller extends InheritedWidget {
  final ControllerState state;
  const Controller({required this.state, required super.child, super.key});

  @override
  bool updateShouldNotify(old) {
    return true;
  }
}
