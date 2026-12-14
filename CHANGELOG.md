# Changelog

All notable changes to the project `PureDartUI` will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## 0.2.0

- Re-mirrored the Flutter 3.50.3 `dart:ui` color implementation: floating-point color components, `ColorSpace`, `Color.from`, `withValues`, `toARGB32`, wide-gamut conversions, color-space-aware interpolation, floating-point alpha blending, and luminance calculation.
- Preserved the legacy integer color constructors and accessors as deprecated compatibility APIs, matching Flutter's migration path.
- Synchronized the ported geometry documentation and constructor form with Flutter 3.50.3, including corrected `Size.isEmpty`, `centerRight`, and `bottomCenter` documentation.
- Removed integer interpolation helpers that became unused after the floating-point color migration.
- Added behavioral coverage for color, geometry, and interpolation primitives.
- Included the Flutter BSD license text and copyright attribution for the adapted `dart:ui` sources.

## 0.1.10
- Deleted the vacuous `expect(true, isTrue)` placeholder test; the package is a verbatim extraction of Flutter SDK code and honestly has no test coverage today.

- Provided a link to [webduet.de](https://webduet.de "The Modern Planet-Scale Site for Your Ambitions") into `README`.
- Enhanced [Fresher's badge](https://github.com/signmotion/fresher).
- Upgraded dependencies.

## 0.1.9

- Enhanced `README`: added an opening speech in Welcome section, What's New section, shorted sentences, replaced badges with supported platforms to <https://badgen.net/pub>, etc.
- Upgraded dependencies.

## 0.1.8

- Added a link to [CodeTriangle](https://codetriage.com) in `README`.
- Provided CodeFactor badge in `README`.
- Added emojis to **Usage** and **Welcome** sections in `README`.
- Changed a representation of supported platforms and SDKs in `README`.
- Upgraded dependencies.

## 0.1.7

- Updated `README`.

## 0.1.6

- Updated badges, added a help for first-time contributors in **Welcome** section, included supported platforms and SDKs, and provided **Motivation** section in`README`.

## 0.1.5

- Provided CI.
- Enhanced `README`.
- Added `README` with resources to the example folder.

## 0.1.4

- Renamed the example file.

## 0.1.3

- Updated `README`.

## 0.1.2

- Updated `README`.
- Added to imported standard math library a prefix `math`.

## 0.1.1

- Updated `README`.
- Upgraded dependencies.

## 0.1.0

- Initial release.
