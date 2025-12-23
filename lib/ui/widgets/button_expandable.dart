import 'package:flutter/material.dart';

class ButtonExpandable extends StatefulWidget {
  const ButtonExpandable({
    super.key,
    required this.title,
    required this.childToShow,
  });
  final String title;
  final Widget childToShow;

  @override
  State<ButtonExpandable> createState() => _ButtonState();
}

class _ButtonState extends State<ButtonExpandable> {
  bool isOpen = false;

  String get title => widget.title;
  Widget get childToShow => widget.childToShow;

  @override
  Widget build(context) {
    return Container(
      margin: EdgeInsets.only(top: 8, left: 8, right: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.grey.shade100, spreadRadius: 4, blurRadius: 20),
        ],
      ),
      child: Column(
        children: [
          InkWell(
            splashColor: Colors.grey[100],
            onTap: () {
              setState(() {
                isOpen = !isOpen;
              });
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.grey[900],
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  Icon(
                    isOpen
                        ? Icons.arrow_drop_up_rounded
                        : Icons.arrow_drop_down_rounded,
                    size: 33,
                  ),
                ],
              ),
            ),
          ),
          if (isOpen) const Divider(),
          if (isOpen)
            SizedBox(
              // color: Colors.grey[900],
              height: 200,
              child: childToShow,
            ),
        ],
      ),
    );
  }
}
