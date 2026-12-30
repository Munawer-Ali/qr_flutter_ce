# qr_flutter_ce

A maintained fork of [qr_flutter](https://pub.dev/packages/qr_flutter). The original has not had a release since May 2023 and still depends on `qr` 3.x, which clashes with packages like `printing` that moved on. This fork keeps the same API, so switching takes two lines.

All credit for the original library goes to Luke Freeman and the [QR.Flutter authors](https://github.com/theyakka/qr.flutter).

<img src="https://raw.githubusercontent.com/Munawer-Ali/qr_flutter_ce/main/screenshots/qr_flutter.png" width="360" alt="QR codes with classic, rounded and soft-corner styles" />

## Switching from qr_flutter

```yaml
dependencies:
  qr_flutter_ce: ^5.0.3
```

```dart
import 'package:qr_flutter_ce/qr_flutter.dart';
```

If you used `QrErrorCorrectLevel.L / M / Q / H`, rename them to `.low / .medium / .quartile / .high` (this comes from `qr` 4.0). See the [changelog](CHANGELOG.md) for everything that changed.

## What's fixed in this fork

- Works with `qr` 4.x (no more version conflicts with `printing` etc.)
- Logo cutout (`safeArea`), rounded eyes and modules, gradients - merged upstream years ago but never released
- Embedded image no longer flickers or disappears on rebuild
- `errorStateBuilder` shows correctly for data that is too long
- Round logos are clipped properly

Found a bug? [Open an issue](https://github.com/Munawer-Ali/qr_flutter_ce/issues).

# Features
- Null safety
- Built on [QR - Dart](https://github.com/kevmoo/qr.dart)
- Automatic QR code version/type detection or manual entry 
- Supports QR code versions 1 - 40
- Error correction / redundancy
- Configurable output size, padding, background and foreground colors
- Supports image overlays
- Export to image data to save to file or use in memory
- No internet connection required

# Installing

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  qr_flutter_ce: ^5.0.3
```

Requires Dart 3.11 / Flutter 3.41 or newer.

# Getting started
To start, import the dependency in your code:

```dart
import 'package:qr_flutter_ce/qr_flutter.dart';
```

Next, to render a basic QR code you can use the following code (or something like it):

```dart
QrImageView(
  data: '1234567890',
  version: QrVersions.auto,
  size: 200.0,
),
```

Depending on your data requirements you may want to tweak the QR code output. The following options are available:

| Property                  | Type                 | Description                                                                                                                                                                                         |
|---------------------------|----------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `version`                 | int                  | `QrVersions.auto` or a value between 1 and 40. See http://www.qrcode.com/en/about/version.html for limitations and details.                                                                         |
| `errorCorrectionLevel`    | QrErrorCorrectLevel  | A `QrErrorCorrectLevel` value. e.g.: `QrErrorCorrectLevel.low`.                                                                                                                                     |
| `size`                    | double               | The (square) size of the image. If not given, will auto size using shortest size constraint.                                                                                                        |
| `padding`                 | EdgeInsetsGeometry   | Padding surrounding the QR code data.                                                                                                                                                               |
| `backgroundColor`         | Color                | The background color (default is none).                                                                                                                                                             |
| `eyeStyle`                | QrEyeStyle           | Configures the QR code eyes' (corners') shape and color.                                                                                                                                            |
| `dataModuleStyle`         | QrDataModuleStyle    | Configures the shape and the color of the dots.                                                                                                                                                     |
| `gapless`                 | bool                 | Adds an extra pixel in size to prevent gaps (default is true).                                                                                                                                      |
| `errorStateBuilder`       | QrErrorBuilder       | Allows you to show an error state `Widget` in the event there is an error rendering the QR code (e.g.: version is too low, input is too long, etc).                                                 |
| `constrainErrorBounds`    | bool                 | If true, the error `Widget` will be constrained to the square that the QR code was going to be drawn in. If false, the error state `Widget` will grow/shrink to whatever size it needs.             |
| `embeddedImage`           | ImageProvider        | An `ImageProvider` that defines an image to be overlaid in the center of the QR code.                                                                                                               |
| `embeddedImageStyle`      | QrEmbeddedImageStyle | Properties to style the embedded image.                                                                                                                                                             |
| `embeddedImageEmitsError` | bool                 | If true, any failure to load the embedded image will trigger the `errorStateBuilder` or render an empty `Container`. If false, the QR code will be rendered and the embedded image will be ignored. |
| `semanticsLabel`          | String               | `semanticsLabel` will be used by screen readers to describe the content of the QR code.                                                                                                             |
| `borderRadius`            | double               | Setting corner rounding for shape types `QrEyeShape.square`, `QrDataModuleShape.square`, `EmbeddedImageShape.square`. Set in appropriate styles.                                                    |
| `roundedOutsideCorners`   | bool                 | If true, the outer corners of the data are rounded. Set to `QrDataModuleStyle`. Rounded to `borderRadius` by default. Only `QrDataModuleShape.square`.                                              |
| `outsideBorderRadius`     | double               | It is set if the outer rounding `outsideBorderRadius` should differ from the inner one `borderRadius`. No more than `borderRadius`. Only `QrDataModuleShape.square`                                 |
| `gradient`                | Gradient             | Changing the solid color of the code to a gradient, e.g. `LinearGradient`.                                                                                                                          | 
| `safeArea`                | bool                 | If true, data is hidden behind the `embeddedImage`. Set to `QrEmbeddedImageStyle`.                                                                                                                  |
| `safeAreaMultiplier`      | double               | Multiplier `safeArea` size.                                                                                                                                                                         |

# Examples

There is a simple, working, example Flutter app in the `/example` directory. You can use it to play with all
the options. 

Also, the following examples give you a quick overview on how to use the library.

A basic QR code will look something like:

```dart
QrImageView(
  data: 'This is a simple QR code',
  version: QrVersions.auto,
  size: 320,
  gapless: false,
)
```

A QR code with an image (from your application's assets) will look like:

```dart
QrImageView(
  data: 'This QR code has an embedded image as well',
  version: QrVersions.auto,
  size: 320,
  gapless: false,
  embeddedImage: AssetImage('assets/images/my_embedded_image.png'),
  embeddedImageStyle: QrEmbeddedImageStyle(
    size: Size(80, 80),
  ),
)
```

To show an error state in the event that the QR code can't be validated:

```dart
QrImageView(
  data: 'This QR code will show the error state instead',
  version: 1,
  size: 320,
  gapless: false,
  errorStateBuilder: (cxt, err) {
    return Container(
      child: Center(
        child: Text(
          'Uh oh! Something went wrong...',
          textAlign: TextAlign.center,
        ),
      ),
    );
  },
)
```

A QR code with inside and outside corners rounding and safe area of embedded image:

```dart
QrImageView(
  data: 'London is the capital of Great Britain',
  version: QrVersions.auto,
  size: 320,
  eyeStyle: const QrEyeStyle(
    borderRadius: 10,
  ),
  dataModuleStyle: const QrDataModuleStyle(
    borderRadius: 5,
    roundedOutsideCorners: true,
  ),
  embeddedImage: AssetImage('assets/images/my_embedded_image.png'),
  embeddedImageStyle: QrEmbeddedImageStyle(
    size: Size.square(40),
    color: Colors.white,
    safeArea: true,
    safeAreaMultiplier: 1.1,
    embeddedImageShape: EmbeddedImageShape.square,
    borderRadius: 10,
  ),
)
```

A QR code with gradient:

```dart
QrImageView(
  data: 'Rainbow after the rain',
  version: QrVersions.auto,
  size: 320,
  gradient: LinearGradient(
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
      colors: [
      Color(0xffff0000),
      Color(0xffffa500),
      Color(0xffffff00),
      Color(0xff008000),
      Color(0xff0000ff),
      Color(0xff4b0082),
      Color(0xffee82ee),
    ],
  ),
)
```

# Outro
## Credits
Thanks to Kevin Moore for his awesome [QR - Dart](https://github.com/kevmoo/qr.dart) library. It's the core of this library.

For author/contributor information, see the `AUTHORS` file.

## License

QR.Flutter is released under a BSD-3 license. See `LICENSE` for details.

## FAQ

**Is qr_flutter still maintained?**
The original `qr_flutter` package has not had a release in a long time and many issues and pull requests are still open. `qr_flutter_ce` is a maintained fork that keeps the same API and gets regular updates.

**How do I migrate from qr_flutter to qr_flutter_ce?**
Change the dependency in `pubspec.yaml` to `qr_flutter_ce` and replace `package:qr_flutter/` with `package:qr_flutter_ce/` in your imports. That's it.

**qr_flutter version conflict with qr / printing?**
`qr_flutter` 4.1.0 pins `qr: ^3.0.1`, so it can't be used with packages that depend on `qr` 4.x (for example newer `printing` versions). `qr_flutter_ce` uses `qr: ^4.0.0`, which fixes the conflict.

**Where do I report bugs?**
On the [qr_flutter_ce issue tracker](https://github.com/Munawer-Ali/qr_flutter_ce/issues).
