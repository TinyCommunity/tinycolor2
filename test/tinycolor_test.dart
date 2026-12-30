import 'dart:ui' show ColorSpace;

import 'package:flutter/painting.dart' show Color, HSLColor, HSVColor;
import 'package:flutter_test/flutter_test.dart';
import 'package:tinycolor2/tinycolor2.dart';

void expectHex(Color actual, String expectedHex8) {
  expect(TinyColor.fromColor(actual).toHex8(), expectedHex8);
}

void main() {
  const Color white = Color(0xFFFFFFFF);
  const Color black = Color(0xFF000000);
  const Color red = Color(0xFFFF0000);
  const Color blue = Color(0xFF0000FF);
  const Color steel = Color(0xFF336699);

  group('TinyColor constructors', () {
    test('fromColor()', () {
      final tc = TinyColor.fromColor(steel);
      expect(tc.originalColor, steel);
      expect(tc.toColor(), steel);
      expect(tc.color, steel);
    });

    test('fromARGB()', () {
      expect(
        TinyColor.fromARGB(0x80, 0x11, 0x22, 0x33).toColor(),
        const Color.fromARGB(0x80, 0x11, 0x22, 0x33),
      );
    });

    test('fromRGBO()', () {
      expect(
        TinyColor.fromRGBO(0x11, 0x22, 0x33, 0.5).toColor(),
        const Color.fromRGBO(0x11, 0x22, 0x33, 0.5),
      );
    });

    test('fromHSLColor()', () {
      final hsl = HSLColor.fromColor(steel);
      final tc = TinyColor.fromHSLColor(hsl);
      final actual = tc.toHSLColor();
      expect(tc.toColor(), hsl.toColor());
      expect(actual.alpha, closeTo(hsl.alpha, 1e-6));
      expect(actual.hue, closeTo(hsl.hue, 1e-6));
      expect(actual.saturation, closeTo(hsl.saturation, 1e-6));
      expect(actual.lightness, closeTo(hsl.lightness, 1e-6));
    });

    test('fromHSVColor()', () {
      final hsv = HSVColor.fromColor(steel);
      final tc = TinyColor.fromHSVColor(hsv);
      final actual = tc.toHSVColor();
      expect(tc.toColor(), hsv.toColor());
      expect(actual.alpha, closeTo(hsv.alpha, 1e-6));
      expect(actual.hue, closeTo(hsv.hue, 1e-6));
      expect(actual.saturation, closeTo(hsv.saturation, 1e-6));
      expect(actual.value, closeTo(hsv.value, 1e-6));
    });

    test('fromString()', () {
      expectHex(TinyColor.fromString('#ff0000').toColor(), 'ffff0000');
      expectHex(TinyColor.fromString('#336699').toColor(), 'ff336699');
      expectHex(TinyColor.fromString('black').toColor(), 'ff000000');
    });
  });

  group('TinyColor properties', () {
    test('getBrightness()', () {
      expect(TinyColor.fromColor(white).getBrightness(), 255.0);
      expect(TinyColor.fromColor(black).getBrightness(), 0.0);
      expect(TinyColor.fromColor(red).getBrightness(), closeTo(76.245, 1e-6));
      expect(TinyColor.fromColor(steel).getBrightness(), closeTo(92.565, 1e-6));
    });

    test('isLight() and isDark()', () {
      expect(TinyColor.fromColor(white).isLight(), isTrue);
      expect(TinyColor.fromColor(white).isDark(), isFalse);
      expect(TinyColor.fromColor(black).isLight(), isFalse);
      expect(TinyColor.fromColor(black).isDark(), isTrue);
      expect(TinyColor.fromColor(steel).isLight(), isFalse);
      expect(TinyColor.fromColor(steel).isDark(), isTrue);
    });

    test('isLight() and isDark() at brightness 128.0 boundary', () {
      final dark = TinyColor.fromColor(const Color(0xFF7F7F7F));
      final light = TinyColor.fromColor(const Color(0xFF808080));

      expect(dark.getBrightness(), 127.0);
      expect(dark.isDark(), isTrue);
      expect(dark.isLight(), isFalse);

      expect(light.getBrightness(), 128.0);
      expect(light.isLight(), isTrue);
      expect(light.isDark(), isFalse);
    });

    test('getLuminance()', () {
      expect(
        TinyColor.fromColor(white).getLuminance(),
        white.computeLuminance(),
      );
      expect(
        TinyColor.fromColor(steel).getLuminance(),
        steel.computeLuminance(),
      );
    });

    test('toHex8()', () {
      expect(TinyColor.fromColor(white).toHex8(), 'ffffffff');
      expect(TinyColor.fromColor(black).toHex8(), 'ff000000');
      expect(TinyColor.fromColor(const Color(0x05102030)).toHex8(), '05102030');
      const p3White = Color.from(
        alpha: 1.0,
        red: 1.0,
        green: 1.0,
        blue: 1.0,
        colorSpace: ColorSpace.displayP3,
      );
      expect(TinyColor.fromColor(p3White).toHex8(), 'ffffffff');
    });

    test('toARGB32()', () {
      expect(TinyColor.fromColor(white).toARGB32(), 0xFFFFFFFF);
      expect(
        TinyColor.fromColor(const Color(0x05102030)).toARGB32(),
        0x05102030,
      );
    });

    test('getAlphaFromOpacity()', () {
      expect(TinyColor.getAlphaFromOpacity(0.0), 0);
      expect(TinyColor.getAlphaFromOpacity(0.5), 128);
      expect(TinyColor.getAlphaFromOpacity(1.0), 255);
    });
  });

  group('TinyColor channel modifications', () {
    test('setAlpha() (deprecated)', () {
      // ignore: deprecated_member_use_from_same_package
      expect(TinyColor.fromColor(white).setAlpha(0x00).color.a, 0.0);
    });

    test('setOpacity() (deprecated)', () {
      // ignore: deprecated_member_use_from_same_package
      expect(TinyColor.fromColor(white).setOpacity(0.5).color.a, 0.5);
    });

    test('setValues() (deprecated)', () {
      expect(
        // ignore: deprecated_member_use_from_same_package
        TinyColor.fromColor(white).setValues(alpha: 0.5, red: 0.25).color,
        const Color.from(alpha: 0.5, red: 0.25, green: 1.0, blue: 1.0),
      );
    });

    test('withValues()', () {
      expect(
        TinyColor.fromColor(white).withValues(alpha: 0.5, red: 0.25).color,
        const Color.from(alpha: 0.5, red: 0.25, green: 1.0, blue: 1.0),
      );
      expect(
        TinyColor.fromColor(
          white,
        ).withValues(colorSpace: ColorSpace.displayP3).color.colorSpace,
        ColorSpace.displayP3,
      );
    });

    test('withAlpha()', () {
      expect(TinyColor.fromColor(white).withAlpha(0x00).color.a, 0.0);
    });

    test('withRed()', () {
      expect(
        TinyColor.fromColor(white).withRed(0x00).color,
        const Color(0xFF00FFFF),
      );
    });

    test('withGreen()', () {
      expect(
        TinyColor.fromColor(white).withGreen(0x00).color,
        const Color(0xFFFF00FF),
      );
    });

    test('withBlue()', () {
      expect(
        TinyColor.fromColor(white).withBlue(0x00).color,
        const Color(0xFFFFFF00),
      );
    });
  });

  group('TinyColor color modifications', () {
    test('lighten()', () {
      expectHex(TinyColor.fromColor(red).lighten(0).color, 'ffff0000');
      expectHex(TinyColor.fromColor(red).lighten().color, 'ffff3333');
      expectHex(TinyColor.fromColor(red).lighten(100).color, 'ffffffff');
      expectHex(TinyColor.fromColor(steel).lighten(20).color, 'ff6699cc');
      // Flutter's HSLColor.fromColor(black) produces saturation 1.0 (hue 0.0),
      // so lighten(20) yields dark red (#660000) instead of grey (#333333).
      expectHex(TinyColor.fromColor(black).lighten(20).color, 'ff660000');
    });

    test('brighten()', () {
      expect(TinyColor.fromColor(steel).brighten(0).color, steel);
      expectHex(TinyColor.fromColor(steel).brighten().color, 'ff4d80b3');
      expectHex(TinyColor.fromColor(steel).brighten(20).color, 'ff6699cc');
      expect(TinyColor.fromColor(black).brighten(100).color, white);
      expect(TinyColor.fromColor(white).brighten().color, white);

      const p3 = Color.from(
        alpha: 1.0,
        red: 0.2,
        green: 0.4,
        blue: 0.6,
        colorSpace: ColorSpace.displayP3,
      );
      final brightened = TinyColor.fromColor(p3).brighten(10).color;
      expect(brightened.colorSpace, ColorSpace.displayP3);
      expect(brightened.r, closeTo(0.3, 1e-6));
      expect(brightened.g, closeTo(0.5, 1e-6));
      expect(brightened.b, closeTo(0.7, 1e-6));
    });

    test('darken()', () {
      expectHex(TinyColor.fromColor(white).darken(0).color, 'ffffffff');
      expectHex(TinyColor.fromColor(white).darken().color, 'ffe6e6e6');
      expectHex(TinyColor.fromColor(white).darken(100).color, 'ff000000');
      expectHex(TinyColor.fromColor(red).darken(20).color, 'ff990000');
      expectHex(TinyColor.fromColor(steel).darken(20).color, 'ff1a334d');
    });

    test('tint()', () {
      expect(TinyColor.fromColor(red).tint(0).color, red);
      expect(TinyColor.fromColor(red).tint(20).color, const Color(0xFFFF3333));
      expect(TinyColor.fromColor(red).tint(100).color, white);
    });

    test('shade()', () {
      expect(TinyColor.fromColor(red).shade(0).color, red);
      expect(TinyColor.fromColor(red).shade(20).color, const Color(0xFFCC0000));
      expect(TinyColor.fromColor(red).shade(100).color, black);
      expect(TinyColor.fromColor(white).shade().color, const Color(0xFFE6E6E6));
    });

    test('desaturate()', () {
      expectHex(TinyColor.fromColor(red).desaturate(0).color, 'ffff0000');
      expectHex(TinyColor.fromColor(red).desaturate(20).color, 'ffe61919');
      expectHex(TinyColor.fromColor(red).desaturate(100).color, 'ff808080');
      expectHex(TinyColor.fromColor(steel).desaturate(20).color, 'ff476685');
    });

    test('saturate()', () {
      expectHex(TinyColor.fromColor(steel).saturate(0).color, 'ff336699');
      expectHex(TinyColor.fromColor(steel).saturate(20).color, 'ff1f66ad');
      expectHex(TinyColor.fromColor(red).saturate(20).color, 'ffff0000');
    });

    test('greyscale()', () {
      expectHex(TinyColor.fromColor(red).greyscale().color, 'ff808080');
      expectHex(TinyColor.fromColor(steel).greyscale().color, 'ff666666');
      expectHex(TinyColor.fromColor(white).greyscale().color, 'ffffffff');
    });

    test('spin()', () {
      expectHex(TinyColor.fromColor(red).spin(0).color, 'ffff0000');
      expectHex(TinyColor.fromColor(red).spin(360).color, 'ffff0000');
      expectHex(TinyColor.fromColor(red).spin(-360).color, 'ffff0000');
      expectHex(TinyColor.fromColor(red).spin(90).color, 'ff80ff00');
      expectHex(TinyColor.fromColor(red).spin(-90).color, 'ff8000ff');
      expectHex(TinyColor.fromColor(steel).spin(90).color, 'ff993399');
      expectHex(TinyColor.fromColor(steel).spin(-90).color, 'ff339933');
    });

    test('complement()', () {
      expectHex(TinyColor.fromColor(red).complement().color, 'ff00ffff');
      expectHex(TinyColor.fromColor(blue).complement().color, 'ffffff00');
      expectHex(TinyColor.fromColor(steel).complement().color, 'ff996633');
    });

    test('mix()', () {
      expect(TinyColor.fromColor(white).mix(black, 0).color, white);
      expect(TinyColor.fromColor(white).mix(black, 100).color, black);
      expect(
        TinyColor.fromColor(white).mix(black).color,
        const Color(0xFF808080),
      );
      expect(TinyColor.fromColor(red).mix(blue).color, const Color(0xFF800080));
      expect(
        TinyColor.fromColor(steel).mix(blue).color,
        const Color(0xFF1A33CC),
      );
    });

    test('range validation throws RangeError', () {
      expect(() => TinyColor.fromColor(red).lighten(-1), throwsRangeError);
      expect(() => TinyColor.fromColor(red).lighten(101), throwsRangeError);
      expect(() => TinyColor.fromColor(red).brighten(-1), throwsRangeError);
      expect(() => TinyColor.fromColor(red).brighten(101), throwsRangeError);
      expect(() => TinyColor.fromColor(red).darken(-1), throwsRangeError);
      expect(() => TinyColor.fromColor(red).darken(101), throwsRangeError);
      expect(() => TinyColor.fromColor(red).tint(-1), throwsRangeError);
      expect(() => TinyColor.fromColor(red).tint(101), throwsRangeError);
      expect(() => TinyColor.fromColor(red).shade(-1), throwsRangeError);
      expect(() => TinyColor.fromColor(red).shade(101), throwsRangeError);
      expect(() => TinyColor.fromColor(red).desaturate(-1), throwsRangeError);
      expect(() => TinyColor.fromColor(red).desaturate(101), throwsRangeError);
      expect(() => TinyColor.fromColor(red).saturate(-1), throwsRangeError);
      expect(() => TinyColor.fromColor(red).saturate(101), throwsRangeError);
      expect(() => TinyColor.fromColor(red).mix(blue, -1), throwsRangeError);
      expect(() => TinyColor.fromColor(red).mix(blue, 101), throwsRangeError);
    });
  });

  group('TinyColor utilities', () {
    test('clone()', () {
      final original = TinyColor.fromColor(steel);
      final cloned = original.clone();
      expect(cloned, original);
      expect(identical(cloned, original), isFalse);
      expect(cloned.color, steel);
    });

    group('equality and hashCode', () {
      test('equal value and hashCode', () {
        final a = TinyColor.fromColor(steel);
        final b = TinyColor.fromColor(steel);
        expect(a, b);
        expect(a.hashCode, b.hashCode);
      });

      test('identical instance', () {
        final a = TinyColor.fromColor(steel);
        expect(a == a, isTrue);
      });

      test('different color', () {
        final a = TinyColor.fromColor(steel);
        final b = TinyColor.fromColor(red);
        expect(a == b, isFalse);
      });

      test('different colorSpace', () {
        const srgb = Color.from(alpha: 1.0, red: 1.0, green: 1.0, blue: 1.0);
        const p3 = Color.from(
          alpha: 1.0,
          red: 1.0,
          green: 1.0,
          blue: 1.0,
          colorSpace: ColorSpace.displayP3,
        );
        expect(TinyColor.fromColor(srgb) == TinyColor.fromColor(p3), isFalse);
      });

      test('non-TinyColor object', () {
        final a = TinyColor.fromColor(white);
        // ignore: unrelated_type_equality_checks
        expect(a == white, isFalse);
      });
    });

    test('toString()', () {
      expect(TinyColor.fromColor(white).toString(), 'TinyColor($white)');
    });
  });

  group('TinyColorExtension', () {
    test('conversions', () {
      expect(steel.toTinyColor(), TinyColor.fromColor(steel));
      expect(steel.toHSVColor(), HSVColor.fromColor(steel));
      expect(steel.toHSLColor(), HSLColor.fromColor(steel));
      expect(white.toHex8(), 'ffffffff');
      expect(const Color(0x05102030).toHex8(), '05102030');
    });

    test('properties', () {
      expect(white.isLight, isTrue);
      expect(white.isDark, isFalse);
      expect(black.isLight, isFalse);
      expect(black.isDark, isTrue);
      expect(white.brightness, 255.0);
      expect(steel.brightness, closeTo(92.565, 1e-6));
      expect(steel.luminance, steel.computeLuminance());
    });

    test('modifications', () {
      expectHex(red.lighten(20), 'ffff6666');
      expectHex(steel.brighten(20), 'ff6699cc');
      expectHex(red.darken(20), 'ff990000');
      expect(red.tint(20), const Color(0xFFFF3333));
      expect(red.shade(20), const Color(0xFFCC0000));
      expectHex(red.desaturate(20), 'ffe61919');
      expectHex(steel.saturate(20), 'ff1f66ad');
      expectHex(red.greyscale(), 'ff808080');
      expectHex(red.spin(90), 'ff80ff00');
      expect(red.mix(blue), const Color(0xFF800080));
      expectHex(red.complement(), 'ff00ffff');
    });
  });
}
