import 'dart:math' as math;
import 'dart:ui' show ColorSpace;

import 'package:flutter/painting.dart' show Color, HSLColor, HSVColor;
import 'package:pigment/pigment.dart';
import 'package:tinycolor2/src/util.dart';

class TinyColor {
  final Color originalColor;
  Color _color;

  @Deprecated('Use TinyColor.fromColor() instead.')
  TinyColor(this.originalColor) : _color = originalColor;

  TinyColor.fromColor(this.originalColor) : _color = originalColor;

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

  @Deprecated('Use TinyColor.withAlpha() instead.')
  TinyColor setAlpha(int alpha) => withAlpha(alpha);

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
  }) {
    _color = _color.withValues(
      alpha: alpha,
      red: red,
      green: green,
      blue: blue,
      colorSpace: colorSpace,
    );
    return this;
  }

  TinyColor withAlpha(int a) {
    _color = _color.withAlpha(a);
    return this;
  }

  TinyColor withRed(int r) {
    _color = _color.withRed(r);
    return this;
  }

  TinyColor withGreen(int g) {
    _color = _color.withGreen(g);
    return this;
  }

  TinyColor withBlue(int b) {
    _color = _color.withBlue(b);
    return this;
  }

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
    _color = hsl.withLightness(lightness).toColor();
    return this;
  }

  TinyColor brighten([int amount = 10]) {
    final p = RangeError.checkValueInInterval(amount, 0, 100, 'amount') / 100;
    final srgb = _toSRGB(_color);
    _color = Color.fromARGB(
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
    );
    return this;
  }

  TinyColor darken([int amount = 10]) {
    final p = RangeError.checkValueInInterval(amount, 0, 100, 'amount') / 100;
    final hsl = toHSLColor();
    final lightness = clamp01(hsl.lightness - p);
    _color = hsl.withLightness(lightness).toColor();
    return this;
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
    _color = hsl.withSaturation(saturation).toColor();
    return this;
  }

  TinyColor saturate([int amount = 10]) {
    final p = RangeError.checkValueInInterval(amount, 0, 100, 'amount') / 100;
    final hsl = toHSLColor();
    final saturation = clamp01(hsl.saturation + p);
    _color = hsl.withSaturation(saturation).toColor();
    return this;
  }

  TinyColor greyscale() => desaturate(100);

  TinyColor spin(double amount) {
    final hsl = toHSLColor();
    final hue = (hsl.hue + amount) % 360;
    _color = hsl.withHue(hue < 0 ? 360 + hue : hue).toColor();
    return this;
  }

  TinyColor mix(Color toColor, [int amount = 50]) {
    final p = RangeError.checkValueInInterval(amount, 0, 100, 'amount') / 100;
    final fromSrgb = _toSRGB(_color);
    final toSrgb = _toSRGB(toColor);
    final a = _floatToInt8(fromSrgb.a);
    final r = _floatToInt8(fromSrgb.r);
    final g = _floatToInt8(fromSrgb.g);
    final b = _floatToInt8(fromSrgb.b);
    _color = Color.fromARGB(
      ((_floatToInt8(toSrgb.a) - a) * p + a).round(),
      ((_floatToInt8(toSrgb.r) - r) * p + r).round(),
      ((_floatToInt8(toSrgb.g) - g) * p + g).round(),
      ((_floatToInt8(toSrgb.b) - b) * p + b).round(),
    );
    return this;
  }

  TinyColor complement() {
    final hsl = toHSLColor();
    final hue = (hsl.hue + 180) % 360;
    _color = hsl.withHue(hue).toColor();
    return this;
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

  @override
  String toString() => 'TinyColor($_color)';
}

int _floatToInt8(double component) => (component * 255.0).round().clamp(0, 255);

Color _toSRGB(Color color) => color.colorSpace == ColorSpace.sRGB
    ? color
    : color.withValues(colorSpace: ColorSpace.sRGB);
