import 'dart:ui' show ColorSpace;

import 'package:flutter/painting.dart' show Color, HSLColor, HSVColor;
import 'package:flutter_test/flutter_test.dart';
import 'package:tinycolor2/tinycolor2.dart';

void main() {
  group(
    "TinyColor.fromColor()",
    () {
      TinyColor? color;
      setUp(() {
        color = TinyColor.fromColor(const Color(0xFFFFFFFF));
      });
      tearDown(() {
        color = null;
      });
      test(
        ".toColor()",
        () {
          expect(
            color!.toColor(),
            const Color(0xFFFFFFFF),
          );
        },
      );
      group(
        ".toHex8()",
        () {
          test(
            "white",
            () {
              expect(
                color!.toHex8(),
                "ffffffff",
              );
            },
          );
          test(
            "leading zeros",
            () {
              expect(
                TinyColor.fromColor(const Color(0x05102030)).toHex8(),
                "05102030",
              );
            },
          );
          test(
            "displayP3",
            () {
              const p3 = Color.from(
                alpha: 1.0,
                red: 1.0,
                green: 1.0,
                blue: 1.0,
                colorSpace: ColorSpace.displayP3,
              );
              expect(
                TinyColor.fromColor(p3).toHex8(),
                "ffffffff",
              );
            },
          );
        },
      );
      test(
        ".toARGB32()",
        () {
          expect(
            color!.toARGB32(),
            0xFFFFFFFF,
          );
          expect(
            TinyColor.fromColor(const Color(0x05102030)).toARGB32(),
            0x05102030,
          );
        },
      );
      test(
        ".getBrightness()",
        () {
          expect(
            color!.getBrightness(),
            255,
          );
        },
      );
      test(
        ".isLight()",
        () {
          expect(
            color!.isLight(),
            true,
          );
        },
      );
      test(
        ".isDark()",
        () {
          expect(
            color!.isDark(),
            false,
          );
        },
      );
      test(
        ".getLuminance()",
        () {
          expect(
            color!.getLuminance(),
            const Color(0xFFFFFFFF).computeLuminance(),
          );
        },
      );
      test(
        ".setAlpha()",
        () {
          expect(
            // ignore: deprecated_member_use_from_same_package
            color!.setAlpha(0x00).color.a,
            0.0,
          );
        },
      );
      test(
        ".setOpacity()",
        () {
          expect(
            // ignore: deprecated_member_use_from_same_package
            color!.setOpacity(0.5).color.a,
            0.5,
          );
        },
      );
      test(
        ".setValues()",
        () {
          expect(
            // ignore: deprecated_member_use_from_same_package
            color!.setValues(alpha: 0.5, red: 0.25).color,
            const Color.from(alpha: 0.5, red: 0.25, green: 1.0, blue: 1.0),
          );
        },
      );
      test(
        ".withValues()",
        () {
          expect(
            color!.withValues(alpha: 0.5, red: 0.25).color,
            const Color.from(alpha: 0.5, red: 0.25, green: 1.0, blue: 1.0),
          );
          expect(
            color!
                .withValues(colorSpace: ColorSpace.displayP3)
                .color
                .colorSpace,
            ColorSpace.displayP3,
          );
        },
      );
      test(
        ".withAlpha()",
        () {
          expect(
            color!.withAlpha(0x00).color.a,
            0.0,
          );
        },
      );
      test(
        ".withRed()",
        () {
          expect(
            color!.withRed(0x00).color,
            const Color(0xFF00FFFF),
          );
        },
      );
      test(
        ".withGreen()",
        () {
          expect(
            color!.withGreen(0x00).color,
            const Color(0xFFFF00FF),
          );
        },
      );
      test(
        ".withBlue()",
        () {
          expect(
            color!.withBlue(0x00).color,
            const Color(0xFFFFFF00),
          );
        },
      );
      test(
        "getAlphaFromOpacity()",
        () {
          expect(TinyColor.getAlphaFromOpacity(0.0), 0);
          expect(TinyColor.getAlphaFromOpacity(0.5), 128);
          expect(TinyColor.getAlphaFromOpacity(1.0), 255);
        },
      );
      group(
        ".lighten()",
        () {
          test(
            "0",
            () {
              expect(
                color!.lighten(0).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "100",
            () {
              expect(
                color!.lighten(100).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "default",
            () {
              expect(
                color!.lighten().color,
                const Color(0xFFFFFFFF),
              );
            },
          );
        },
      );
      group(
        ".brighten()",
        () {
          test(
            "0",
            () {
              expect(
                color!.brighten(0).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "100",
            () {
              expect(
                color!.brighten(100).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "default",
            () {
              expect(
                color!.brighten().color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "preserves ColorSpace",
            () {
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
            },
          );
        },
      );
      group(
        ".darken()",
        () {
          test(
            "0",
            () {
              expect(
                color!.darken(0).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "100",
            () {
              expect(
                color!.darken(100).color,
                const Color(0xFF000000),
              );
            },
          );
          test(
            "default",
            () {
              expect(
                color!.darken().color,
                const Color(0xFFE6E6E6),
              );
            },
          );
        },
      );
      group(
        ".tint()",
        () {
          test(
            "0",
            () {
              expect(
                color!.tint(0).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "100",
            () {
              expect(
                color!.tint(100).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "default",
            () {
              expect(
                color!.tint().color,
                const Color(0xFFFFFFFF),
              );
            },
          );
        },
      );
      group(
        ".shade()",
        () {
          test(
            "0",
            () {
              expect(
                color!.shade(0).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "100",
            () {
              expect(
                color!.shade(100).color,
                const Color(0xFF000000),
              );
            },
          );
          test(
            "default",
            () {
              expect(
                color!.shade().color,
                const Color(0xFFE6E6E6),
              );
            },
          );
        },
      );
      group(
        ".desaturate()",
        () {
          test(
            "0",
            () {
              expect(
                color!.desaturate(0).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "100",
            () {
              expect(
                color!.desaturate(100).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "default",
            () {
              expect(
                color!.desaturate().color,
                const Color(0xFFFFFFFF),
              );
            },
          );
        },
      );
      group(
        ".saturate()",
        () {
          test(
            "0",
            () {
              expect(
                color!.saturate(0).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "100",
            () {
              expect(
                color!.saturate(100).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "default",
            () {
              expect(
                color!.saturate().color,
                const Color(0xFFFFFFFF),
              );
            },
          );
        },
      );
      test(
        ".greyscale()",
        () {
          expect(
            color!.greyscale().color,
            const Color(0xFFFFFFFF),
          );
        },
      );
      group(
        ".spin()",
        () {
          test(
            "-360",
            () {
              expect(
                color!.spin(-360).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "-180",
            () {
              expect(
                color!.spin(-180).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "0",
            () {
              expect(
                color!.spin(0).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "180",
            () {
              expect(
                color!.spin(180).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "360",
            () {
              expect(
                color!.spin(360).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
        },
      );
      test(
        ".complement()",
        () {
          expect(
            color!.complement().color,
            const Color(0xFFFFFFFF),
          );
        },
      );
      group(
        ".mix()",
        () {
          test(
            "0",
            () {
              expect(
                color!.mix(const Color(0xFF000000), 0).color,
                const Color(0xFFFFFFFF),
              );
            },
          );
          test(
            "100",
            () {
              expect(
                color!.mix(const Color(0xFF000000), 100).color,
                const Color(0xFF000000),
              );
            },
          );
          test(
            "default",
            () {
              expect(
                color!.mix(const Color(0xFF000000)).color,
                const Color(0xFF808080),
              );
            },
          );
        },
      );
      test(
        ".clone()",
        () {
          expect(
            color!.clone(),
            TinyColor.fromColor(const Color(0xFFFFFFFF)),
          );
        },
      );
      test(
        "==",
        () {
          expect(
            color,
            TinyColor.fromColor(const Color(0xFFFFFFFF)),
          );
        },
      );
      test(
        ".toString()",
        () {
          expect(
            color.toString(),
            'TinyColor(${const Color(0xFFFFFFFF)})',
          );
        },
      );
    },
  );

  group(
    "TinyColor.fromHSLColor()",
    () {
      final TinyColor color =
          TinyColor.fromHSLColor(HSLColor.fromColor(const Color(0xFFFFFFFF)));
      test(
        ".toColor()",
        () {
          expect(
            color.toColor(),
            const Color(0xFFFFFFFF),
          );
        },
      );
      test(
        ".toHSLColor()",
        () {
          expect(
            color.toHSLColor(),
            HSLColor.fromColor(const Color(0xFFFFFFFF)),
          );
        },
      );
    },
  );

  group(
    "TinyColor.fromHSVColor()",
    () {
      final TinyColor color =
          TinyColor.fromHSVColor(HSVColor.fromColor(const Color(0xFFFFFFFF)));
      test(
        ".toColor()",
        () {
          expect(
            color.toColor(),
            const Color(0xFFFFFFFF),
          );
        },
      );
      test(
        ".toHSVColor()",
        () {
          expect(
            color.toHSVColor(),
            HSVColor.fromColor(const Color(0xFFFFFFFF)),
          );
        },
      );
    },
  );

  group(
    "TinyColor.fromARGB()",
    () {
      test(
        ".toColor()",
        () {
          expect(
            TinyColor.fromARGB(0x80, 0x11, 0x22, 0x33).toColor(),
            const Color.fromARGB(0x80, 0x11, 0x22, 0x33),
          );
        },
      );
    },
  );

  group(
    "TinyColor.fromRGBO()",
    () {
      test(
        ".toColor()",
        () {
          expect(
            TinyColor.fromRGBO(0x11, 0x22, 0x33, 0.5).toColor(),
            const Color.fromRGBO(0x11, 0x22, 0x33, 0.5),
          );
        },
      );
    },
  );

  group(
    "TinyColorExtension",
    () {
      test(
        ".toHex8()",
        () {
          expect(
            const Color(0xFFFFFFFF).toHex8(),
            "ffffffff",
          );
          expect(
            const Color(0x05102030).toHex8(),
            "05102030",
          );
        },
      );
    },
  );
}
