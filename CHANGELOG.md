# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

## 1.1.0

### Added

- Added a pure-Dart `Locale` adaptation matching Flutter's `dart:ui` API, including deprecated language and region subtag canonicalization, equality and hash behavior, debugging string output, and BCP47 `toLanguageTag()` output.

## 1.0.2

### Changed

- Shortened the pubspec description to the PubDev-compatible length without changing the package API or behavior.

### CI/Infra

- Regenerated the Dart CI workflow from the Fresher template; the format gate now scans tracked Dart files instead of generated or ignored build output.

## 1.0.1

### Changed

- Updated development dependency constraints: `test` `^1.34.0`.

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.

## 0.2.0

### Breaking

- Re-mirrored the Flutter 3.50.3 `dart:ui` color implementation: floating-point color components, `ColorSpace`, `Color.from`, `withValues`, `toARGB32`, wide-gamut conversions, color-space-aware interpolation, floating-point alpha blending, and luminance calculation.

### Changed

- Preserved the legacy integer color constructors and accessors as deprecated compatibility APIs, matching Flutter's migration path.
- Synchronized ported geometry documentation and constructor forms with Flutter 3.50.3, including corrected `Size.isEmpty`, `centerRight`, and `bottomCenter` documentation.
- Removed integer interpolation helpers that became unused after the floating-point color migration.

### CI/Infra

- Added behavioral coverage for color, geometry, and interpolation primitives.
- Included the Flutter BSD license text and copyright attribution for adapted `dart:ui` sources.

## 0.1.10

### Docs

- Added the webduet.de link and refreshed the Fresher badge.

### CI/Infra

- Deleted the vacuous placeholder test and upgraded dependencies.

## 0.1.9

### Docs

- Iterated on README presentation and platform metadata.

### CI/Infra

- Upgraded dependencies.

## 0.1.8

### Docs

- Added contribution, quality, platform, and SDK information to README.

### CI/Infra

- Upgraded dependencies.

## 0.1.7

### Docs

- Updated README.

## 0.1.6

### Docs

- Updated badges, contributor guidance, supported platforms, SDK metadata, and motivation documentation.

## 0.1.5

### Docs

- Added package and example documentation resources.

### CI/Infra

- Added CI.

## 0.1.4

### CI/Infra

- Renamed the example file.

## 0.1.3

### Docs

- Updated README.

## 0.1.2

### Changed

- Prefixed the imported standard math library as `math`.

### Docs

- Updated README.

## 0.1.1

### Docs

- Updated README.

### CI/Infra

- Upgraded dependencies.

## 0.1.0

### Added

- Initial release.
