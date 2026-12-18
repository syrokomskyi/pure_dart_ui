[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/pure_dart_ui/master/images/warpgogol-mark.png) open engineering

Pure-Dart adaptations of `dart:ui` foundation classes — `Color`, `Offset`, `Size`, `Rect`, `Locale`, and the lerp helpers — so packages and tools that need them run on the VM without the Flutter engine.


API fingerprint:

```dart
const color = Color(0xFFAABBCC);
const offset = Offset(3, 4);
const rect = Rect.fromLTWH(0, 0, 100, 50);
const locale = Locale('zh', 'CN');
```

[![Pub version](https://img.shields.io/pub/v/pure_dart_ui.svg)](https://pub.dev/packages/pure_dart_ui)
[![CI](https://github.com/syrokomskyi/pure_dart_ui/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/pure_dart_ui/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/pure_dart_ui)](https://pub.dev/packages/pure_dart_ui/score)

[pub.dev](https://pub.dev/packages/pure_dart_ui) | [API reference](https://pub.dev/documentation/pure_dart_ui/latest/) | [Repository](https://github.com/syrokomskyi/pure_dart_ui) | [License](https://github.com/syrokomskyi/pure_dart_ui/blob/master/LICENSE)

## Quick start

### For coding agents

Copy a task into your coding agent.

**Integrate the package:**

```text
Add the Dart package `pure_dart_ui` to this project.

Inspect the installed package version and public API. Use `package:pure_dart_ui/pure_dart_ui.dart` instead of `dart:ui` so supported color, geometry, locale, and interpolation code runs on the plain Dart VM while preserving existing behavior. Handle relevant failures and resource ownership. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Port a Flutter-dependent geometry utility to the command line:**

```text
Port a small geometry, color, or locale utility that currently imports `dart:ui` to run as a pure Dart command-line program with `pure_dart_ui`.

Replace the `dart:ui` import, keep the same `Rect`, `Offset`, `Color`, or `Locale` logic working, and run the program.

Inspect the installed package version and public API before changing code. Preserve existing behavior, handle relevant failures and resource ownership, and make any required project changes. Keep the implementation self-contained, add or update a minimal working example and relevant tests, then run static analysis and tests. Report the package version, changed files, and verification results.
```

### Deterministic setup

Install the package:

```sh
dart pub add pure_dart_ui
```

Import it:

```dart
import 'package:pure_dart_ui/pure_dart_ui.dart';
```

Use the familiar `dart:ui` types without Flutter:

```dart
print(const Color(0xFFAABBCC));
print(const Offset(3, 4).distance);
print(const Rect.fromLTWH(0, 0, 100, 50));
print(const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans', countryCode: 'CN').toLanguageTag());
```

```text
Color(alpha: 1.0000, red: 0.6667, green: 0.7333, blue: 0.8000, colorSpace: ColorSpace.sRGB)
5.0
Rect.fromLTRB(0.0, 0.0, 100.0, 50.0)
zh-Hans-CN
```

## Capability map

The package mirrors a slice of `dart:ui` with the same API shape, adapted from the Flutter sources for the pure Dart VM.

| Member | Kind | Description |
| --- | --- | --- |
| `Color` | class | Immutable color with floating-point components, the modern `withValues` API, legacy integer constructors, and `ColorSpace` support. |
| `ColorSpace` | enum | `sRGB`, `extendedSRGB`, and `displayP3`. |
| `OffsetBase` | abstract class | Common base for `Offset` and `Size` with comparison operators. |
| `Offset` | class | 2D vector with distance, direction, scaling, and translation operators. |
| `Size` | class | Width-height pair with aspect ratio and containment helpers. |
| `Rect` | class | Immutable rectangle with construction, intersection, and containment geometry. |
| `Locale` | class | Unicode language, script, and region identifier with deprecated-subtag canonicalization and BCP47 output. |
| `lerpDouble` | function | Linear interpolation tolerating null operands. |
| `clampDouble` | function | Clamps a value into a range. |

Anything in `dart:ui` beyond this slice — painting, text layout, image codecs, windowing — is not part of the package.

## Usage

The examples assume the import:

```dart
import 'package:pure_dart_ui/pure_dart_ui.dart';
```

### Colors

```dart
const color = Color(0xFFAABBCC);
print(color);
```

```text
Color(alpha: 1.0000, red: 0.6667, green: 0.7333, blue: 0.8000, colorSpace: ColorSpace.sRGB)
```

### Geometry

```dart
print(const Offset(3, 4).distance);
print(const Size(10, 20));
print(const Rect.fromLTWH(0, 0, 100, 50));
```

```text
5.0
Size(10.0, 20.0)
Rect.fromLTRB(0.0, 0.0, 100.0, 50.0)
```

### Locales

```dart
const locale = Locale.fromSubtags(
  languageCode: 'zh',
  scriptCode: 'Hans',
  countryCode: 'CN',
);
print(locale);
print(locale.toLanguageTag());
print(const Locale('iw').languageCode);
```

```text
zh_Hans_CN
zh-Hans-CN
he
```

### Interpolation helpers

```dart
print(lerpDouble(0, 10, 0.5));
print(clampDouble(15, 0, 10));
```

```text
5.0
10.0
```

### Unblocking server and CLI use of Flutter-bound packages

A package that only uses `dart:ui` for these foundation types can often run on the VM by swapping the import line `dart:ui` for `package:pure_dart_ui/pure_dart_ui.dart`. The same trick applies to your own shared libraries.

Use the capability map for the complete API surface. Generated API documentation gives member-level signatures.

## Contracts and limitations

The package is pure Dart and runs everywhere the Dart SDK runs — VM, web, and compiled targets.

This is a deliberate subset: only the classes listed in the capability map exist. Code that touches painting, text layout, or image codecs in `dart:ui` still needs Flutter.

The adaptation tracks the Flutter engine sources, where `Color` components are floating-point values; code compiled against the legacy integer-only assumptions may behave differently in edge rounding cases. `Locale` mirrors Flutter's subtag canonicalization but does not validate every CLDR subtag at construction time, matching `dart:ui`. The types are structurally similar to `dart:ui`'s but are not the same types — values do not pass across the Flutter boundary without conversion.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

The workflow does not measure coverage, test the lower Dart SDK bound, or run matrix builds across operating systems.

See [Dart CI](https://github.com/syrokomskyi/pure_dart_ui/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/pure_dart_ui/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/pure_dart_ui/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/pure_dart_ui/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

The original package scaffolding is distributed under the [MIT License](https://github.com/syrokomskyi/pure_dart_ui/blob/master/LICENSE).

Portions of `lib/src/` are adapted from the Flutter engine's `dart:ui` sources and remain Copyright 2013 The Flutter Authors. Those adapted portions are distributed under the BSD-style license in [`LICENSE-FLUTTER`](https://github.com/syrokomskyi/pure_dart_ui/blob/master/LICENSE-FLUTTER).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

Maintained using [fresher](https://github.com/syrokomskyi/fresher).

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/pure_dart_ui/master/images/warpgogol-mark.png) open engineering
