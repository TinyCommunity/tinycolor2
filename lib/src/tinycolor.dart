import 'dart:math' as math;
import 'dart:ui' show ColorSpace;

import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter/painting.dart' show Color, HSLColor, HSVColor;
import 'package:pigment/pigment.dart';
import 'package:tinycolor2/src/util.dart';

@immutable
class TinyColor {
  final Color originalColor;
  final Color _color;

  @Deprecated('Use TinyColor.fromColor() instead.')
  const TinyColor(this.originalColor) : _color = originalColor;

  const TinyColor.fromColor(this.originalColor) : _color = originalColor;

  factory TinyColor.fromARGB(int a, int r, int g, int b) =>
      TinyColor.fromColor(Color.fromARGB(a, r, g, b));

  factory TinyColor.fromRGBO(int r, int g, int b, double opacity) =>
      TinyColor.fromColor(Color.fromRGBO(r, g, b, opacity));

  @Deprecated('Use TinyColor.fromColor(Color.fromARGB(a, r, g, b)) instead.')
  factory TinyColor.fromRGB({
    required int r,
    required int g,
    required int b,
    int a = 255,
  }) =>
      TinyColor.fromColor(Color.fromARGB(a, r, g, b));

  @Deprecated('Use TinyColor.fromHSLColor() instead.')
  factory TinyColor.fromHSL(HSLColor hsl) => TinyColor.fromColor(hsl.toColor());

  factory TinyColor.fromHSLColor(HSLColor hsl) =>
      TinyColor.fromColor(hsl.toColor());

  @Deprecated('Use TinyColor.fromHSVColor() instead.')
  factory TinyColor.fromHSV(HSVColor hsl) => TinyColor.fromHSVColor(hsl);

  factory TinyColor.fromHSVColor(HSVColor hsv) =>
      TinyColor.fromColor(hsv.toColor());

  factory TinyColor.fromString(String string) =>
      TinyColor.fromColor(Pigment.fromString(string));

  bool isDark() => getBrightness() < 128.0;

  bool isLight() => !isDark();

  double getBrightness() {
    final srgb = _toSRGB(_color);
    return (_floatToInt8(srgb.r) * 299 +
            _floatToInt8(srgb.g) * 587 +
            _floatToInt8(srgb.b) * 114) /
        1000;
  }

  double getLuminance() => _color.computeLuminance();

  TinyColor setAlpha(int alpha) => TinyColor.fromColor(_color.withAlpha(alpha));

  @Deprecated('Use TinyColor.withValues(alpha: opacity) instead.')
  TinyColor setOpacity(double opacity) => withValues(alpha: opacity);

  @Deprecated('Use TinyColor.withValues() instead.')
  TinyColor setValues({
    double? alpha,
    double? red,
    double? green,
    double? blue,
  }) =>
      withValues(
        alpha: alpha,
        red: red,
        green: green,
        blue: blue,
      );

  TinyColor withValues({
    double? alpha,
    double? red,
    double? green,
    double? blue,
    ColorSpace? colorSpace,
  }) =>
      TinyColor.fromColor(
        _color.withValues(
          alpha: alpha,
          red: red,
          green: green,
          blue: blue,
          colorSpace: colorSpace,
        ),
      );

  TinyColor withAlpha(int a) => TinyColor.fromColor(_color.withAlpha(a));

  TinyColor withRed(int r) => TinyColor.fromColor(_color.withRed(r));

  TinyColor withGreen(int g) => TinyColor.fromColor(_color.withGreen(g));

  TinyColor withBlue(int b) => TinyColor.fromColor(_color.withBlue(b));

  static int getAlphaFromOpacity(double opacity) =>
      Color.getAlphaFromOpacity(opacity);

  Color toColor() => _color;

  @Deprecated('Use TinyColor.toHSVColor() instead.')
  HSVColor toHsv() => toHSVColor();

  HSVColor toHSVColor() => HSVColor.fromColor(_color);

  @Deprecated('Use TinyColor.toHSLColor() instead.')
  HSLColor toHsl() => HSLColor.fromColor(_color);

  HSLColor toHSLColor() => HSLColor.fromColor(_color);

  String toHex8() {
    final srgb = _toSRGB(_color);
    return [srgb.a, srgb.r, srgb.g, srgb.b]
        .map((c) => _floatToInt8(c).toRadixString(16).padLeft(2, '0'))
        .join();
  }

  TinyColor clone() => TinyColor.fromColor(_color);

  TinyColor lighten([int amount = 10]) {
    final p = RangeError.checkValueInInterval(amount, 0, 100, 'amount') / 100;
    final hsl = toHSLColor();
    final lightness = clamp01(hsl.lightness + p);
    return TinyColor.fromColor(hsl.withLightness(lightness).toColor());
  }

  TinyColor brighten([int amount = 10]) {
    final p = RangeError.checkValueInInterval(amount, 0, 100, 'amount') / 100;
    final srgb = _toSRGB(_color);
    return TinyColor.fromColor(
      Color.fromARGB(
        _floatToInt8(srgb.a),
        math.max(
          0,
          math.min(
            255,
            _floatToInt8(srgb.r) - (255 * -p).round(),
          ),
        ),
        math.max(
          0,
          math.min(
            255,
            _floatToInt8(srgb.g) - (255 * -p).round(),
          ),
        ),
        math.max(
          0,
          math.min(
            255,
            _floatToInt8(srgb.b) - (255 * -p).round(),
          ),
        ),
      ),
    );
  }

  TinyColor darken([int amount = 10]) {
    final p = RangeError.checkValueInInterval(amount, 0, 100, 'amount') / 100;
    final hsl = toHSLColor();
    final lightness = clamp01(hsl.lightness - p);
    return TinyColor.fromColor(hsl.withLightness(lightness).toColor());
  }

  TinyColor tint([int amount = 10]) => mix(
        const Color.fromRGBO(255, 255, 255, 1.0),
        amount,
      );

  TinyColor shade([int amount = 10]) => mix(
        const Color.fromRGBO(0, 0, 0, 1.0),
        amount,
      );

  TinyColor desaturate([int amount = 10]) {
    final p = RangeError.checkValueInInterval(amount, 0, 100, 'amount') / 100;
    final hsl = toHSLColor();
    final saturation = clamp01(hsl.saturation - p);
    return TinyColor.fromColor(hsl.withSaturation(saturation).toColor());
  }

  TinyColor saturate([int amount = 10]) {
    final p = RangeError.checkValueInInterval(amount, 0, 100, 'amount') / 100;
    final hsl = toHSLColor();
    final saturation = clamp01(hsl.saturation + p);
    return TinyColor.fromColor(hsl.withSaturation(saturation).toColor());
  }

  TinyColor greyscale() => desaturate(100);

  TinyColor spin(double amount) {
    final hsl = toHSLColor();
    final hue = (hsl.hue + amount) % 360;
    return TinyColor.fromColor(
      hsl.withHue(hue < 0 ? 360 + hue : hue).toColor(),
    );
  }

  TinyColor mix(Color toColor, [int amount = 50]) {
    final p = RangeError.checkValueInInterval(amount, 0, 100, 'amount') / 100;
    final fromSrgb = _toSRGB(_color);
    final toSrgb = _toSRGB(toColor);
    final a = _floatToInt8(fromSrgb.a);
    final r = _floatToInt8(fromSrgb.r);
    final g = _floatToInt8(fromSrgb.g);
    final b = _floatToInt8(fromSrgb.b);
    return TinyColor.fromColor(
      Color.fromARGB(
        ((_floatToInt8(toSrgb.a) - a) * p + a).round(),
        ((_floatToInt8(toSrgb.r) - r) * p + r).round(),
        ((_floatToInt8(toSrgb.g) - g) * p + g).round(),
        ((_floatToInt8(toSrgb.b) - b) * p + b).round(),
      ),
    );
  }

  TinyColor complement() {
    final hsl = toHSLColor();
    final hue = (hsl.hue + 180) % 360;
    return TinyColor.fromColor(hsl.withHue(hue).toColor());
  }

  Color get color => toColor();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TinyColor &&
          runtimeType == other.runtimeType &&
          color == other.color;

  @override
  int get hashCode => color.hashCode;

  @Deprecated('Use == instead.')
  bool equals(Object other) => this == other;
}

int _floatToInt8(double component) => (component * 255.0).round().clamp(0, 255);

Color _toSRGB(Color color) => color.colorSpace == ColorSpace.sRGB
    ? color
    : color.withValues(colorSpace: ColorSpace.sRGB);
