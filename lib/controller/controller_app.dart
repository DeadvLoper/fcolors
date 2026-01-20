import 'package:fcolors/utils/local_storage.dart';
import 'package:flutter/material.dart';

class ControllerApp extends StatefulWidget {
  const ControllerApp({super.key, required this.child});
  final Widget child;

  @override
  State<ControllerApp> createState() => ControllerAppState();

  static ControllerAppState of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<Controller>()!.state;
  }
}

class ControllerAppState extends State<ControllerApp> {
  final LocalStorage localStorage = LocalStorage();
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;
  set themeMode(ThemeMode theme) => setState(() {
    _themeMode = theme;
    LocalStorage.instance.setBool(
      themeMode == ThemeMode.dark ? true : false,
      'isDarkMode',
    );
  });

  Future<void> loadThemeMode() async {
    final bool? isDarkMode = await LocalStorage.instance.getBool('isDarkMode');
    if (isDarkMode == null || isDarkMode == false) {
      themeMode = ThemeMode.light;
    } else {
      themeMode = ThemeMode.dark;
    }
  }

  @override
  void initState() {
    loadThemeMode();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Controller(state: this, child: widget.child);
  }
}

class Controller extends InheritedWidget {
  final ControllerAppState state;
  const Controller({super.key, required this.state, required super.child});

  @override
  bool updateShouldNotify(__) {
    return true;
  }
}
