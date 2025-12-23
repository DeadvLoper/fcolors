sealed class ColorSpace {
  const ColorSpace();

  List<ChannelValue> colorChannels();
}

class RGB extends ColorSpace {
  /// 0-255 red
  final double r;

  /// 0-255 green
  final double g;

  /// 0-255 blue
  final double b;

  const RGB({required this.r, required this.g, required this.b});

  @override
  List<ChannelValue> colorChannels() {
    return [
      ChannelValue(channel: 'R', value: r, channelId: Channels.r),
      ChannelValue(channel: 'G', value: g, channelId: Channels.g),
      ChannelValue(channel: 'B', value: b, channelId: Channels.b),
    ];
  }
}

class HSV extends ColorSpace {
  /// 0-360 hue
  final double h;

  /// 0-1 saturation
  final double s;

  /// 0-1 value
  final double v;
  const HSV({required this.h, required this.s, required this.v});

  @override
  List<ChannelValue> colorChannels() {
    return [
      ChannelValue(channel: 'H', value: h, channelId: Channels.h),
      ChannelValue(channel: 'S', value: s, channelId: Channels.s),
      ChannelValue(channel: 'V', value: v, channelId: Channels.v),
    ];
  }
}

class ChannelValue {
  /// Name for the channel
  final String channel;

  // Channel id
  final Channels channelId;

  /// Value for the channel
  final double value;

  const ChannelValue({
    required this.channel,
    required this.value,
    required this.channelId,
  });
}

enum Channels { r, g, b, h, s, v, c, m, y, k }
