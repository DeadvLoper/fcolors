import 'package:fcolors/controller/controller_app.dart';
import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/core/theme.dart';
import 'package:fcolors/ui/pages/page_color_picker.dart';
import 'package:fcolors/ui/pages/page_image_color_picker.dart';
import 'package:fcolors/utils/enum_color_models.dart';
import 'package:flutter/material.dart';

class PageHome extends StatefulWidget {
  const PageHome({super.key});

  @override
  State<PageHome> createState() => _HomePageState();
}

class _HomePageState extends State<PageHome> {
  int _index = 0;

  ThemeData get theme => Theme.of(context);

  final List<Widget> _pages = [
    const PageImageColorPicker(),
    const PageColorPicker(),
  ];

  set index(int i) => setState(() {
    _index = i;
  });

  @override
  Widget build(context) {
    final ControllerAppState state = ControllerApp.of(context);
    final ControllerColorState colorPickerState = ControllerColor.of(context);
    return SafeArea(
      child: Scaffold(
        drawer: Drawer(
          backgroundColor: state.themeMode == ThemeMode.dark
              ? theme.colorScheme.inverseSurface
              : theme.colorScheme.surface,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border.symmetric(horizontal: BorderSide()),
                  ),
                  child: ListTile(
                    leading: Icon(
                      Icons.sunny,
                      color: state.themeMode == ThemeMode.dark
                          ? theme.colorScheme.onInverseSurface
                          : theme.colorScheme.onSurface,
                    ),
                    title: Text(
                      'Dark Mode',
                      style: TextStyle(
                        color: state.themeMode == ThemeMode.dark
                            ? theme.colorScheme.onInverseSurface
                            : theme.colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    trailing: Switch(
                      value: state.themeMode == ThemeMode.dark,
                      onChanged: (t) => state.themeMode = t
                          ? ThemeMode.dark
                          : ThemeMode.light,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        appBar: AppBar(
          title: Text('Fcolors'),
          actions: [
            SizedBox(
              width: 150,
              child: TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: AppTheme.colorScheme.onPrimary,
                ),
                child: Text(colorPickerState.colorModel.name.toUpperCase()),
                onPressed: () {
                  final ColorModels currentModel = colorPickerState.colorModel;
                  final int newIndex =
                      // if last element, then reset back to the first
                      currentModel.index == ColorModels.values.length - 1
                      ? 0
                      : currentModel.index + 1;
                  colorPickerState.updateColorModel(ColorModels.values[newIndex]);
                },
              ),
            ),
          ],
        ),
        body: Stack(
          children: [
            _pages[_index], 
            Positioned(
              bottom: 10,
              left: 10,
              right: 10,
              child: _buildCustomBottomNavBar(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomBottomNavBar() {
    return ClipPath(
      clipper: ShapeBorderClipper(shape: StadiumBorder()),
      clipBehavior: Clip.antiAlias,
      child: BottomNavigationBar(
        elevation: 25,
        onTap: (i) => index = i,
        currentIndex: _index,
        items: [
          BottomNavigationBarItem(
            label: 'Image Picker',
            icon: Icon(Icons.image_search_rounded),
          ),
          BottomNavigationBarItem(
            label: 'Color Inspector',
            icon: Icon(Icons.color_lens),
          ),
        ],
      ),
    );
  }
}
