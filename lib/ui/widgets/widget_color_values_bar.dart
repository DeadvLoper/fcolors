import 'package:fcolors/controller/controller_color.dart';
import 'package:flutter/material.dart';
import 'package:fcolors/utils/color_spaces.dart';

class WidgetColorValuesBar extends StatefulWidget {
  const WidgetColorValuesBar({required this.colorSpace, super.key});
  final ColorSpace colorSpace;

  @override
  State<StatefulWidget> createState() => _ColorValuesBarState();
}

class _ColorValuesBarState extends State<WidgetColorValuesBar> {
  Size get _size => MediaQuery.of(context).size;

  @override
  Widget build(context) {
    return Container(
      decoration: _buildDecoration(),
      padding: EdgeInsets.only(left: 5, top: 5, right: 0, bottom: 5),
      child: _buildRow(),
    );
  }

  BoxDecoration _buildDecoration() {
    return BoxDecoration(
      color: Colors.grey[800],
      borderRadius: BorderRadius.circular(5),
      boxShadow: [
        BoxShadow(color: Colors.grey, offset: Offset(-1, -1), blurRadius: 1),
      ],
    );
  }

  Row _buildRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [..._buildChildren(), _buildEditButton()],
    );
  }

  List<Widget> _buildChildren() {
    return [
      for (final ChannelValue channelValue in widget.colorSpace.colorChannels())
        _buildChild(channelValue),
    ];
  }

  Widget _buildChild(ChannelValue channelValue) {
    return Container(
      margin: EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        border: Border.all(),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: EdgeInsets.all(4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            channelValue.channel,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 5),
          _decoratedText(channelValue.value.toStringAsFixed(1).padLeft(5, '0')),
        ],
      ),
    );
  }

  Widget _decoratedText(String text) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(color: Colors.grey[900]!, spreadRadius: 5, blurRadius: 13),
        ],
      ),
      child: Text(text, style: TextStyle(color: Colors.white)),
    );
  }

  Widget _buildEditButton() {
    return GestureDetector(
      onTap: () => _showBottomSheet(),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Icon(Icons.edit, color: Colors.white),
      ),
    );
  }

  void _showBottomSheet() {
    showModalBottomSheet(
      enableDrag: true,
      showDragHandle: true,
      context: context,
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (final ChannelValue channel
                      in widget.colorSpace.colorChannels())
                    SizedBox(
                      width:
                          (_size.width /
                              widget.colorSpace.colorChannels().length) -
                          16,
                      child: TextField(
                        keyboardType: TextInputType.numberWithOptions(),
                        onChanged: (value) {
                          _onChanged(value, channelId: channel.channelId);
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          label: Text(channel.channel.toUpperCase()),
                        ),
                      ),
                    ),
                ],
              ),
              Text('Channels will be updated as you make changes.'),
            ],
          ),
        );
      },
    );
  }

  void _onChanged(String value, {required Channels channelId}) {
    final double? n = double.tryParse(value);
    if (n == null) return;

    // Max and Min check
    final ControllerColorState state = ControllerColor.of(context);
    switch (channelId) {
      case Channels.r:
        if (n < 0 || n > 255) return;
        state.color = state.color.withRed(n.round());
      case Channels.g:
        if (n < 0 || n > 255) return;
        state.color = state.color.withGreen(n.round());
      case Channels.b:
        if (n < 0 || n > 255) return;
        state.color = state.color.withBlue(n.round());
      case Channels.h:
        if (n < 0 || n > 360) return;
        state.color = state.hsvColor.withHue(n.toDouble()).toColor();
      case Channels.s:
        if (n < 0 || n > 1) return;
        state.color = state.hsvColor.withSaturation(n.toDouble()).toColor();
      case Channels.v:
        if (n < 0 || n > 1) return;
        state.color = state.hsvColor.withValue(n.toDouble()).toColor();
      default:
    }
  }
}
