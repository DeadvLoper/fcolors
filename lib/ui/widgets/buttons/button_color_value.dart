import 'package:flutter/material.dart';

class ButtonColorValue extends StatefulWidget {
  const ButtonColorValue({
    super.key,
    required this.onColorValueChanged,
    required this.colorValue,
  });
  final void Function(int value) onColorValueChanged;
  final int colorValue;

  @override
  State<ButtonColorValue> createState() => _ButtonColorValueState();
}

class _ButtonColorValueState extends State<ButtonColorValue> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    _controller.addListener(() {
      final int? value = int.tryParse(_controller.text);

      if (value == null) return;
      if (value < 0 || value > 255) return;
      widget.onColorValueChanged(value);
    });
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: 40, maxWidth: 80),
      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 0),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            spreadRadius: 2,
            offset: Offset(1, 1),
          ),
        ],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              cursorColor: Colors.grey[900],
              style: TextStyle(color: Colors.grey[900]),
              decoration: InputDecoration(
                contentPadding: EdgeInsets.all(0),
                border: OutlineInputBorder(borderSide: BorderSide.none),
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  if (widget.colorValue >= 255) return;

                  widget.onColorValueChanged(widget.colorValue + 1);
                  setState(() {
                    _controller.text = (widget.colorValue + 1).toString();
                  });
                },
                child: Icon(
                  Icons.arrow_drop_up,
                  color: Colors.grey[800],
                  size: 20,
                ),
              ),
              GestureDetector(
                onTap: () {
                  if (widget.colorValue <= 0) return;

                  widget.onColorValueChanged(widget.colorValue - 1);
                  setState(() {
                    _controller.text = (widget.colorValue - 1).toString();
                  });
                },
                child: Icon(
                  Icons.arrow_drop_down,
                  color: Colors.grey[800],
                  size: 20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
