import 'package:flutter/material.dart';

class WidgetMultiChildScrollBox extends StatefulWidget {
  const WidgetMultiChildScrollBox({
    super.key,
    required this.correspondingLabels,
    required this.children,
  });

  /// List of children sorted in order to
  /// be shown from left to right
  final List<Widget> children;

  /// List of labels for each child cooresponding
  /// to the nth child in the children
  final List<String> correspondingLabels;

  @override
  State<WidgetMultiChildScrollBox> createState() => _WidgetState();
}

class _WidgetState extends State<WidgetMultiChildScrollBox> {
  List<Widget> get children => widget.children;
  List<String> get labels => widget.correspondingLabels;

  int _index = 0;

  void goToNext(int i) {
    if (_index >= children.length - 1) {
      setState(() {
        _index = 0;
      });
    } else {
      setState(() {
        _index = i;
      });
    }
  }

  void goToPrev(int i) {
    if (_index <= 0) {
      setState(() {
        _index = children.length - 1;
      });
    } else {
      setState(() {
        _index = i;
      });
    }
  }

  @override
  Widget build(context) {
    assert(
      labels.length == children.length,
      'Each child must have only one title and vice versa.',
    );
    assert(labels.isNotEmpty, 'Labels cannot be empty');
    assert(children.isNotEmpty, 'children cannot be empty');
    return LayoutBuilder(
      builder: (context, size) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(
                height: size.maxHeight * .2,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      onPressed: () => goToPrev(_index - 1),
                      icon: Icon(Icons.arrow_circle_left, size: 35),
                    ),
                    SizedBox(
                      width: size.maxWidth * .4,
                      child: Text(
                        labels[_index],
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    IconButton(
                      onPressed: () => goToNext(_index + 1),
                      icon: Icon(Icons.arrow_circle_right, size: 35),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: size.maxHeight * .70,
                width: size.maxWidth * .9,
                child: children[_index],
              ),
            ],
          ),
        );
      },
    );
  }
}
