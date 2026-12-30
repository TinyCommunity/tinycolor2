# tinycolor2
> TinyColor is a small library for Flutter color manipulation and conversion

A port of [tinycolor2](https://github.com/bgrins/TinyColor) by [Brian Grinstead](https://github.com/bgrins)

## Getting Started

A `TinyColor` receives a `Color` as parameter.

```dart
import 'package:tinycolor2/tinycolor2.dart';

final TinyColor tinyColor = TinyColor.fromColor(Colors.green);
```

Now you can also use the package to extend the native `Color` class with all the same features, but simpler.

### Compatibility

This branch targets Flutter `>=3.29.0` (Dart `>=3.7.0 <4.0.0`). For Flutter `3.27.x`, use `v3.2.1`; for Flutter `<=3.26`, use `v3.1.0`.

### ColorSpace Contract

- **sRGB conversion:** `.toHex8()`, `.getBrightness()`, and `.mix()` convert inputs to `ColorSpace.sRGB` and compute 8-bit integer channel values.
- **ColorSpace preservation:** `.brighten()` operates on floating-point components via `Color.from(...)` and preserves the original `ColorSpace`.
- **`extendedSRGB` caveat:** `.getLuminance()` delegates to Flutter's `Color.computeLuminance()`, which asserts `colorSpace != ColorSpace.extendedSRGB`. Convert to `ColorSpace.sRGB` (for example via `.withValues(colorSpace: ColorSpace.sRGB)`) before calling `.getLuminance()`.
- **Flutter transform caveat:** In Flutter's `Color._ClampTransform`, converting `ColorSpace.displayP3` back to `ColorSpace.sRGB` clamps components without applying the matrix transform, so round-tripping wide-gamut colors through `sRGB` may not be exact.

## Constructors

### From Flutter's `Color`

```dart
TinyColor.fromColor(Colors.blue);
```

### From ARGB

```dart
TinyColor.fromARGB(255, 66, 165, 245);
```

### From RGBO

```dart
TinyColor.fromRGBO(66, 165, 245, 1.0);
```

### From a Hex String

The package uses [Pigment](https://pub.dartlang.org/packages/pigment) by [Bregy Malpartida Ramos](https://github.com/bregydoc/) to convert strings to `Color`

```dart
TinyColor.fromString('#FE5567');
```

### From `HSLColor`

```dart
final HSLColor color = HSLColor.fromAHSL(1.0, 250, 57, 30);
TinyColor.fromHSLColor(color);
```

### From `HSVColor`

```dart
final HSVColor color = HSVColor.fromAHSV(1.0, 250, 57, 30);
TinyColor.fromHSVColor(color);
```

## Methods

### Conversions

#### `.toColor()`

Returns the Flutter's `Color`

```dart
final Color color = TinyColor.fromColor(Colors.white).toColor();
```

#### `.toHSLColor()`

Returns the Flutter's `HSLColor`

```dart
final HSLColor color = TinyColor.fromColor(Colors.white).toHSLColor();
```

#### `.toHSVColor()`

Returns the Flutter's `HSVColor`

```dart
final HSVColor color = TinyColor.fromColor(Colors.white).toHSVColor();
```

#### `.toHex8()`

Returns the color as an 8-character lowercase ARGB hex string.

```dart
final String hex = TinyColor.fromColor(Colors.white).toHex8(); // "ffffffff"
// or with Color extension
final String hex = Colors.white.toHex8(); // "ffffffff"
```

#### `.toARGB32()`

Returns a 32-bit ARGB integer representing this color via `Color.toARGB32()`.

```dart
final int argb = TinyColor.fromColor(Colors.white).toARGB32(); // 0xFFFFFFFF
```

### Properties

#### `.isLight()`

Return a boolean indicating whether the color's perceived brightness is light.

```dart
TinyColor.fromString("#ffffff").isLight(); // true
TinyColor.fromString("#000000").isLight(); // false
// or with Color extension
Colors.white.isLight;  // true
```

#### `.isDark()`

Return a boolean indicating whether the color's perceived brightness is dark.

```dart
TinyColor.fromString("#ffffff").isDark(); // false
TinyColor.fromString("#000000").isDark(); // true
// or with Color extension
Colors.white.isDark;  // false
```

#### `.getBrightness()`

Returns the perceived brightness of a color in `ColorSpace.sRGB`, from `0` to `255`, as defined by [Web Content Accessibility Guidelines (Version 1.0)](https://www.w3.org/TR/AERT#color-contrast). Non-sRGB colors are converted to `ColorSpace.sRGB` first.

```dart
TinyColor.fromString("#ffffff").getBrightness(); // 255
TinyColor.fromString("#000000").getBrightness(); // 0
// or with Color extension
Colors.grey.brightness;  // 127
```

#### `.getLuminance()`

Return the perceived luminance of a color, a shorthand for Flutter's `Color.computeLuminance()`. Note that Flutter asserts `colorSpace != ColorSpace.extendedSRGB`.

```dart
TinyColor.fromString("#ffffff").getLuminance();
// or with Color extension
Colors.white.luminance;
```

### Utilities

#### `.clone()`

`clone: function() -> TinyColor`. Instantiate a new `TinyColor` object with the same color. Any changes to the new one won't affect the old one.

```dart
final TinyColor color1 = TinyColor.fromColor(Colors.red);
final TinyColor color2 = color1.clone();
color2.withAlpha(20);
```

#### `==`

`==: function(Object) -> bool`. Compares if `[Object]` is the same `TinyColor` object.

```dart
final TinyColor color1 = TinyColor.fromColor(Colors.blue);
final TinyColor color2 = TinyColor.fromColor(Colors.yellow);
if (color1 == color2) return "same";
else return "different";
```

### Modifications

These methods manipulate the current color, and return it for chaining.

```dart
TinyColor.fromColor(Colors.red).lighten().desaturate().color;
// or with Color extension
Colors.red.lighten().desaturate();
```

#### `.setAlpha()` (Deprecated)

Deprecated in favor of `.withAlpha()`. Sets the alpha value on the current color, from `0` to `255`.

```dart
TinyColor.fromColor(Colors.red).setAlpha(10);
```

#### `.setOpacity()` (Deprecated)

Deprecated in favor of `.withValues(alpha: opacity)`. Sets the alpha value on the current color, from `0.0` to `1.0`.

```dart
TinyColor.fromColor(Colors.red).setOpacity(0.5);
```

#### `.setValues()` (Deprecated)

Deprecated in favor of `.withValues()`. Updates individual floating-point color component values (`alpha`, `red`, `green`, `blue`) via `Color.withValues()`.

```dart
TinyColor.fromColor(Colors.red).setValues(alpha: 0.5);
```

#### `.withValues()`

Updates individual floating-point color component values (`alpha`, `red`, `green`, `blue`) and optional `colorSpace` via `Color.withValues()`.

```dart
TinyColor.fromColor(Colors.red).withValues(alpha: 0.5);
```

#### `.withAlpha()`

Sets the 8-bit alpha value (`0` to `255`) via `Color.withAlpha()`.

```dart
TinyColor.fromColor(Colors.red).withAlpha(128);
```

#### `.withRed()`

Sets the 8-bit red value (`0` to `255`) via `Color.withRed()`.

```dart
TinyColor.fromColor(Colors.red).withRed(128);
```

#### `.withGreen()`

Sets the 8-bit green value (`0` to `255`) via `Color.withGreen()`.

```dart
TinyColor.fromColor(Colors.red).withGreen(128);
```

#### `.withBlue()`

Sets the 8-bit blue value (`0` to `255`) via `Color.withBlue()`.

```dart
TinyColor.fromColor(Colors.red).withBlue(128);
```

#### `TinyColor.getAlphaFromOpacity()`

Converts a floating-point opacity (`0.0` to `1.0`) to an 8-bit alpha integer (`0` to `255`) via `Color.getAlphaFromOpacity()`.

```dart
final int alpha = TinyColor.getAlphaFromOpacity(0.5); // 128
```

#### `.lighten()`

`lighten: function(amount = 10) -> TinyColor`. Lighten the color a given amount, from `0` to `100`. Providing `100` will always return white.

```dart
TinyColor.fromColor(Colors.red).lighten().color;
TinyColor.fromColor(Colors.red).lighten(100).color;
// or with Color extension
Colors.red.lighten(50);
```

#### `.brighten()`

`brighten: function(amount = 10) -> TinyColor`. Brighten the color a given amount, from `0` to `100`.

```dart
TinyColor.fromColor(Colors.black).brighten().color;
// or with Color extension
Colors.black.brighten(50);
```

#### `.darken()`

`darken: function(amount = 10) -> TinyColor`. Darken the color a given amount, from `0` to `100`. Providing `100` will always return black.

```dart
TinyColor.fromColor(Colors.red).darken().color;
TinyColor.fromColor(Colors.red).darken(100).color;
// or with Color extension
Colors.red.darken(50);
```

#### `.tint()`

Mix the color with pure white, from `0` to `100`. Providing `0` will do nothing, providing `100` will always return white.

```dart
TinyColor.fromColor(Colors.red).tint().color;
TinyColor.fromColor(Colors.red).tint(100).color;
// or with Color extension
Colors.red.tint(50);
```

#### `.shade()`

Mix the color with pure black, from `0` to `100`. Providing `0` will do nothing, providing `100` will always return black.

```dart
TinyColor.fromColor(Colors.red).shade().color;
TinyColor.fromColor(Colors.red).shade(100).color;
// or with Color extension
Colors.red.shade(50);
```

#### `.desaturate()`

`desaturate: function(amount = 10) -> TinyColor`. Desaturate the color a given amount, from `0` to `100`. Providing `100` will is the same as calling `greyscale`.

```dart
TinyColor.fromColor(Colors.red).desaturate().color;
TinyColor.fromColor(Colors.red).desaturate(100).color;
// or with Color extension
Colors.red.desaturate(50);
```

#### `.saturate()`

`saturate: function(amount = 10) -> TinyColor`. Saturate the color a given amount, from `0` to `100`.

```dart
TinyColor.fromColor(Colors.red).saturate().color;
// or with Color extension
Colors.red.saturate(50);
```

#### `.greyscale()`

`greyscale: function() -> TinyColor`. Completely desaturates a color into greyscale. Same as calling `desaturate(100)`.

```dart
TinyColor.fromColor(Colors.red).greyscale().color;
// or with Color extension
Colors.red.greyscale();
```

#### `.spin()`

`spin: function(amount) -> TinyColor`. Spin the hue a given amount, from `-360` to `360`. Calling with `0`, `360`, or `-360` will do nothing (since it sets the hue back to what it was before).

```dart
TinyColor.fromColor(Colors.red).spin(180).color;
// or with Color extension
Colors.red.spin(180);

// spin(0) and spin(360) do nothing
TinyColor.fromColor(Colors.red).spin(0).color;
TinyColor.fromColor(Colors.red).spin(360).color;
```

#### `.complement()`

`complement: function() -> TinyColor`. Returns the complementary color for dynamic matching.

```dart
TinyColor.fromColor(Colors.red).complement().color;
// or with Color extension
Colors.red.complement();
```

#### `.mix()`

`mix: function(toColor, amount = 50) -> TinyColor`. Blends the color with another color a given amount, from `0` to `100`.

```dart
TinyColor.fromColor(Colors.red).mix(Colors.yellow, 20).color;
// or with Color extension
Colors.red.mix(Colors.yellow, 20);
```

## Extensions

All methods listed above are included in extensions. Note that some methods has changed to return a `bool` or `double` value instead to match with Dart approach, and the rest would return its original class type instead of `TinyColor`.

### `Color`

```dart
final TinyColor color = Colors.black.toTinyColor();
final HSVColor hsv = Colors.white.toHSVColor();
final HSLColor hsl = Colors.white.toHSLColor();
final String hex = Colors.white.toHex8();
final bool isDark = Colors.yellow.isDark;
final bool isLight = Colors.red.isLight;
final double luminance = Colors.blue.luminance;
final double brightness = Colors.blue.brightness;
final Color newColor = Colors.green.mix(Colors.white, 50);
```
