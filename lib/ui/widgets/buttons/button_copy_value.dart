import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:flutter/material.dart';

class ButtonCopyValue extends StatelessWidget {
  const ButtonCopyValue({super.key, required this.lable, required this.value});
  final String lable;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Text(lable,style: TextStyle(color: Colors.blueGrey,fontWeight: FontWeight.bold,fontSize: 18),),
      trailing: IconButton(
        onPressed: () async {
          await Clipboard.setData(ClipboardData(text: value));
        },
        icon: Icon(Icons.copy),
      ),
    );
  }
}
