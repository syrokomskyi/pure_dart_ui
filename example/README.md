# Example

This example demonstrates `pure_dart_ui` in a single-file Dart program: constructing a color and locale and printing them, entirely on the pure Dart VM.

## Prerequisites

- A Dart SDK matching the package constraint in `pubspec.yaml`.
- Package dependencies installed in the repository root.

## Run

From the package repository root:

```sh
dart pub get
dart run example/main.dart
```

The example source is `example/main.dart`; it resolves the package through the repository root rather than its own `pubspec.yaml`.
