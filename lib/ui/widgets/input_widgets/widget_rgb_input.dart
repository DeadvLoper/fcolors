import 'package:fcolors/controller/controller_color.dart';
import 'package:fcolors/models/f_color_model.dart';
import 'package:flutter/material.dart';

class WidgetRgbInput extends StatefulWidget {
  const WidgetRgbInput({super.key});

  @override
  State<WidgetRgbInput> createState() => _WidgetRgbInputState();
}

class _WidgetRgbInputState extends State<WidgetRgbInput> {
  @override
  Widget build(BuildContext context) {
    final ControllerColorState state = ControllerColor.of(context);
    print(state.color);
    return Column(
      children: [
        _buildTextField((r) {
          final int? r_ = int.tryParse(r);
          if (r_ == null) return;
          print(r_);
          state.setColor = FColor(state.color.withRed(r_).toARGB32());
        }, 'R'),
        _buildTextField((g) {
          final int? g_ = int.tryParse(g);
          if (g_ == null) return;
          state.setColor = FColor(state.color.withGreen(g_).toARGB32());
        }, 'G'),
        _buildTextField((b) {
          final int? b_ = int.tryParse(b);
          if (b_ == null) return;
          state.setColor = FColor(state.color.withBlue(b_).toARGB32());
        }, 'B'),
      ],
    );
  }

  Widget _buildTextField(void Function(String) onChanged, String label) {
    return Expanded(
      child: TextField(
        onChanged: onChanged,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          label: Text(label),
          border: OutlineInputBorder(),
          helper: Text('0-255'),
        ),
      ),
    );
  }
}
