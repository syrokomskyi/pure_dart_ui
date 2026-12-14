// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file of the Flutter project.
//
// This file is a pure-Dart adaptation of Flutter's dart:ui color APIs.
// It removes the dependency on the Flutter engine for projects where pure
// Dart is required.

part of '../pure_dart_ui.dart';

// ignore_for_file: avoid_equals_and_hash_code_on_mutable_classes
// ignore_for_file: comment_references
// ignore_for_file: lines_longer_than_80_chars
// ignore_for_file: prefer_constructors_over_static_methods

Color _scaleAlpha(Color x, double factor) {
  return x.withValues(alpha: clampDouble(x.a * factor, 0, 1));
}

ColorSpace _widerColorSpace(ColorSpace a, ColorSpace b) {
  return a == ColorSpace.displayP3 || b == ColorSpace.displayP3
      ? ColorSpace.displayP3
      : a;
}

/// An immutable color value in ARGB format.
///
/// The color components are stored as floating-point values in the [a], [r],
/// [g], and [b] fields. The legacy integer constructors and accessors remain
/// available for compatibility with `dart:ui`, but the floating-point API is
/// the precise representation.
///
/// See also:
///
///  * [Colors](https://api.flutter.dev/flutter/material/Colors-class.html),
///    which defines the colors found in the Material Design specification.
class Color {
  /// Construct an [ColorSpace.sRGB] color from the lower 32 bits of an [int].
  ///
  /// The bits are interpreted as follows:
  ///
  /// * Bits 24-31 are the alpha value.
  /// * Bits 16-23 are the red value.
  /// * Bits 8-15 are the green value.
  /// * Bits 0-7 are the blue value.
  ///
  /// In other words, if AA is the alpha value in hex, RR the red value in hex,
  /// GG the green value in hex, and BB the blue value in hex, a color can be
  /// expressed as `Color(0xAARRGGBB)`.
  const Color(int value)
      : this._fromARGBC(
          value >> 24,
          value >> 16,
          value >> 8,
          value,
          ColorSpace.sRGB,
        );

  /// Construct a color with floating-point color components.
  ///
  /// Color components allow arbitrary bit depths for color components to be
  /// supported. The values are interpreted relative to the [colorSpace]
  /// argument.
  const Color.from({
    required double alpha,
    required double red,
    required double green,
    required double blue,
    this.colorSpace = ColorSpace.sRGB,
  })  : a = alpha,
        r = red,
        g = green,
        b = blue;

  /// Construct an sRGB color from the lower 8 bits of four integers.
  ///
  /// * `a` is the alpha value, with 0 being transparent and 255 being fully
  ///   opaque.
  /// * `r` is [red], from 0 to 255.
  /// * `g` is [green], from 0 to 255.
  /// * `b` is [blue], from 0 to 255.
  ///
  /// Out of range values are brought into range using modulo 255.
  ///
  /// See also [fromRGBO], which takes the alpha value as a floating point
  /// value.
  const Color.fromARGB(int a, int r, int g, int b)
      : this._fromARGBC(a, r, g, b, ColorSpace.sRGB);

  const Color._fromARGBC(
    int alpha,
    int red,
    int green,
    int blue,
    ColorSpace colorSpace,
  ) : this._fromRGBOC(red, green, blue, (alpha & 0xff) / 255, colorSpace);

  /// Create an sRGB color from red, green, blue, and opacity, similar to
  /// `rgba()` in CSS.
  ///
  /// * `r` is [red], from 0 to 255.
  /// * `g` is [green], from 0 to 255.
  /// * `b` is [blue], from 0 to 255.
  /// * `opacity` is alpha channel of this color as a double, with 0.0 being
  ///   transparent and 1.0 being fully opaque.
  ///
  /// Out of range values are brought into range using modulo 255.
  ///
  /// See also [fromARGB], which takes the opacity as an integer value.
  const Color.fromRGBO(int r, int g, int b, double opacity)
      : this._fromRGBOC(r, g, b, opacity, ColorSpace.sRGB);

  const Color._fromRGBOC(
    int r,
    int g,
    int b,
    double opacity,
    this.colorSpace,
  )   : a = opacity,
        r = (r & 0xff) / 255,
        g = (g & 0xff) / 255,
        b = (b & 0xff) / 255;

  /// The alpha channel of this color.
  final double a;

  /// The red channel of this color.
  final double r;

  /// The green channel of this color.
  final double g;

  /// The blue channel of this color.
  final double b;

  /// The color space of this color.
  final ColorSpace colorSpace;

  static int _floatToInt8(double x) {
    return (x * 255.0).round().clamp(0, 255);
  }

  /// A 32 bit value representing this color.
  ///
  /// This getter is a _stub_. It is recommended instead to use the explicit
  /// [toARGB32] method.
  @Deprecated(
    'Use component accessors like .r or .g, or toARGB32 for an explicit conversion',
  )
  int get value => toARGB32();

  /// Returns a 32-bit value representing this color.
  ///
  /// The returned value is compatible with the default constructor
  /// ([Color.new]) but does _not_ guarantee to result in the same color due to
  /// imprecisions in numeric conversions.
  ///
  /// Unlike accessing the floating point equivalent channels individually
  /// ([a], [r], [g], [b]), this method is intentionally _lossy_, and scales
  /// each channel using `(channel * 255.0).round().clamp(0, 255)`.
  int toARGB32() {
    return _floatToInt8(a) << 24 |
        _floatToInt8(r) << 16 |
        _floatToInt8(g) << 8 |
        _floatToInt8(b) << 0;
  }

  /// The alpha channel of this color in an 8 bit value.
  ///
  /// A value of 0 means this color is fully transparent. A value of 255 means
  /// this color is fully opaque.
  @Deprecated('Use (*.a * 255.0).round().clamp(0, 255)')
  int get alpha => (0xff000000 & value) >> 24;

  /// The alpha channel of this color as a double.
  ///
  /// A value of 0.0 means this color is fully transparent. A value of 1.0 means
  /// this color is fully opaque.
  @Deprecated('Use .a.')
  double get opacity => alpha / 0xFF;

  /// The red channel of this color in an 8 bit value.
  @Deprecated('Use (*.r * 255.0).round().clamp(0, 255)')
  int get red => (0x00ff0000 & value) >> 16;

  /// The green channel of this color in an 8 bit value.
  @Deprecated('Use (*.g * 255.0).round().clamp(0, 255)')
  int get green => (0x0000ff00 & value) >> 8;

  /// The blue channel of this color in an 8 bit value.
  @Deprecated('Use (*.b * 255.0).round().clamp(0, 255)')
  int get blue => (0x000000ff & value) >> 0;

  /// Returns a new color with the provided components updated.
  ///
  /// Each component ([alpha], [red], [green], [blue]) represents a
  /// floating-point value; see [Color.from] for details and examples.
  ///
  /// If [colorSpace] is provided, and is different than the current color
  /// space, the component values are updated before transforming them to the
  /// provided [ColorSpace].
  Color withValues({
    double? alpha,
    double? red,
    double? green,
    double? blue,
    ColorSpace? colorSpace,
  }) {
    Color? updatedComponents;
    if (alpha != null || red != null || green != null || blue != null) {
      updatedComponents = Color.from(
        alpha: alpha ?? a,
        red: red ?? r,
        green: green ?? g,
        blue: blue ?? b,
        colorSpace: this.colorSpace,
      );
    }
    if (colorSpace != null && colorSpace != this.colorSpace) {
      final transform = _getColorTransform(this.colorSpace, colorSpace);
      return transform.transform(updatedComponents ?? this, colorSpace);
    } else {
      return updatedComponents ?? this;
    }
  }

  /// Returns a new color that matches this color with the alpha channel
  /// replaced with `a` (which ranges from 0 to 255).
  ///
  /// Out of range values will have unexpected effects.
  Color withAlpha(int a) {
    return Color.fromARGB(a, red, green, blue);
  }

  /// Returns a new color that matches this color with the alpha channel
  /// replaced with the given `opacity` (which ranges from 0.0 to 1.0).
  ///
  /// Out of range values will have unexpected effects.
  @Deprecated('Use .withValues() to avoid precision loss.')
  Color withOpacity(double opacity) {
    assert(opacity >= 0.0 && opacity <= 1.0);
    return withAlpha((255.0 * opacity).round());
  }

  /// Returns a new color that matches this color with the red channel replaced
  /// with `r` (which ranges from 0 to 255).
  ///
  /// Out of range values will have unexpected effects.
  Color withRed(int r) {
    return Color.fromARGB(alpha, r, green, blue);
  }

  /// Returns a new color that matches this color with the green channel
  /// replaced with `g` (which ranges from 0 to 255).
  ///
  /// Out of range values will have unexpected effects.
  Color withGreen(int g) {
    return Color.fromARGB(alpha, red, g, blue);
  }

  /// Returns a new color that matches this color with the blue channel replaced
  /// with `b` (which ranges from 0 to 255).
  ///
  /// Out of range values will have unexpected effects.
  Color withBlue(int b) {
    return Color.fromARGB(alpha, red, green, b);
  }

  // See <https://www.w3.org/TR/WCAG20/#relativeluminancedef>
  static double _linearizeColorComponent(double component) {
    if (component <= 0.03928) {
      return component / 12.92;
    }
    return math.pow((component + 0.055) / 1.055, 2.4) as double;
  }

  /// Returns a brightness value between 0 for darkest and 1 for lightest.
  ///
  /// Represents the relative luminance of the color. This value is
  /// computationally expensive to calculate.
  ///
  /// See <https://en.wikipedia.org/wiki/Relative_luminance>.
  double computeLuminance() {
    assert(colorSpace != ColorSpace.extendedSRGB);
    // See <https://www.w3.org/TR/WCAG20/#relativeluminancedef>
    final R = _linearizeColorComponent(r);
    final G = _linearizeColorComponent(g);
    final B = _linearizeColorComponent(b);
    return 0.2126 * R + 0.7152 * G + 0.0722 * B;
  }

  /// Linearly interpolate between two colors.
  ///
  /// If either color is null, this function linearly interpolates from a
  /// transparent instance of the other color.
  ///
  /// The `t` argument represents position on the timeline, with 0.0 meaning
  /// that the interpolation has not started, returning `a` (or something
  /// equivalent to `a`), 1.0 meaning that the interpolation has finished,
  /// returning `b` (or something equivalent to `b`), and values in between
  /// meaning that the interpolation is at the relevant point on the timeline
  /// between `a` and `b`. The interpolation can be extrapolated beyond 0.0 and
  /// 1.0, so negative values and values greater than 1.0 are valid. Each
  /// channel will be clamped to the range 0 to 1.
  ///
  /// If the two colors are in different color spaces, both are converted to
  /// the wider gamut color space before interpolating. The result will be in
  /// the wider gamut color space.
  static Color? lerp(Color? x, Color? y, double t) {
    assert(x?.colorSpace != ColorSpace.extendedSRGB);
    assert(y?.colorSpace != ColorSpace.extendedSRGB);
    if (y == null) {
      if (x == null) {
        return null;
      } else {
        return _scaleAlpha(x, 1.0 - t);
      }
    } else {
      if (x == null) {
        return _scaleAlpha(y, t);
      } else {
        final Color a;
        final Color b;
        final ColorSpace resultColorSpace;
        if (x.colorSpace == y.colorSpace) {
          a = x;
          b = y;
          resultColorSpace = x.colorSpace;
        } else {
          resultColorSpace = _widerColorSpace(x.colorSpace, y.colorSpace);
          a = x.withValues(colorSpace: resultColorSpace);
          b = y.withValues(colorSpace: resultColorSpace);
        }
        return Color.from(
          alpha: clampDouble(_lerpDouble(a.a, b.a, t), 0, 1),
          red: clampDouble(_lerpDouble(a.r, b.r, t), 0, 1),
          green: clampDouble(_lerpDouble(a.g, b.g, t), 0, 1),
          blue: clampDouble(_lerpDouble(a.b, b.b, t), 0, 1),
          colorSpace: resultColorSpace,
        );
      }
    }
  }

  /// Combine the foreground color as a transparent color over top of a
  /// background color, and return the resulting combined color.
  ///
  /// This uses standard alpha blending ("SRC over DST") rules to produce a
  /// blended color from two colors.
  static Color alphaBlend(Color foreground, Color background) {
    assert(foreground.colorSpace == background.colorSpace);
    assert(foreground.colorSpace != ColorSpace.extendedSRGB);
    final alpha = foreground.a;
    if (alpha == 0) {
      // Foreground completely transparent.
      return background;
    }
    final invAlpha = 1 - alpha;
    var backAlpha = background.a;
    if (backAlpha == 1) {
      // Opaque background case.
      return Color.from(
        alpha: 1,
        red: alpha * foreground.r + invAlpha * background.r,
        green: alpha * foreground.g + invAlpha * background.g,
        blue: alpha * foreground.b + invAlpha * background.b,
        colorSpace: foreground.colorSpace,
      );
    } else {
      // General case.
      backAlpha = backAlpha * invAlpha;
      final outAlpha = alpha + backAlpha;
      assert(outAlpha != 0);
      return Color.from(
        alpha: outAlpha,
        red: (foreground.r * alpha + background.r * backAlpha) / outAlpha,
        green: (foreground.g * alpha + background.g * backAlpha) / outAlpha,
        blue: (foreground.b * alpha + background.b * backAlpha) / outAlpha,
        colorSpace: foreground.colorSpace,
      );
    }
  }

  /// Returns an alpha value representative of the provided [opacity] value.
  ///
  /// The [opacity] value may not be null.
  static int getAlphaFromOpacity(double opacity) {
    return (clampDouble(opacity, 0.0, 1.0) * 255).round();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is Color &&
        other.a == a &&
        other.r == r &&
        other.g == g &&
        other.b == b &&
        other.colorSpace == colorSpace;
  }

  @override
  int get hashCode => Object.hash(a, r, g, b, colorSpace);

  @override
  String toString() =>
      'Color(alpha: ${a.toStringAsFixed(4)}, red: ${r.toStringAsFixed(4)}, green: ${g.toStringAsFixed(4)}, blue: ${b.toStringAsFixed(4)}, colorSpace: $colorSpace)';
}

/// A color space used to interpret floating-point color channel values.
///
/// See also: https://en.wikipedia.org/wiki/Color_space
enum ColorSpace {
  /// The sRGB color space.
  ///
  /// See also: https://en.wikipedia.org/wiki/SRGB
  sRGB,

  /// A color space that is backwards compatible with sRGB but can represent
  /// colors outside of that gamut with values outside of `[0..1]`.
  extendedSRGB,

  /// The Display P3 color space.
  ///
  /// This is a wide gamut color space that has broad hardware support. When
  /// used on a platform that doesn't support Display P3, the colors will be
  /// clamped to sRGB.
  ///
  /// See also: https://en.wikipedia.org/wiki/DCI-P3
  displayP3,
}

abstract class _ColorTransform {
  Color transform(Color color, ColorSpace resultColorSpace);
}

class _IdentityColorTransform implements _ColorTransform {
  const _IdentityColorTransform();

  @override
  Color transform(Color color, ColorSpace resultColorSpace) => color;
}

class _ClampTransform implements _ColorTransform {
  const _ClampTransform(this.child);

  final _ColorTransform child;

  @override
  Color transform(Color color, ColorSpace resultColorSpace) {
    return Color.from(
      alpha: clampDouble(color.a, 0, 1),
      red: clampDouble(color.r, 0, 1),
      green: clampDouble(color.g, 0, 1),
      blue: clampDouble(color.b, 0, 1),
      colorSpace: resultColorSpace,
    );
  }
}

// sRGB standard constants for transfer functions.
// See https://en.wikipedia.org/wiki/SRGB.
const double _kSrgbGamma = 2.4;
const double _kSrgbLinearThreshold = 0.04045;
const double _kSrgbLinearSlope = 12.92;
const double _kSrgbEncodedOffset = 0.055;
const double _kSrgbEncodedDivisor = 1.055;
const double _kSrgbLinearToEncodedThreshold = 0.0031308;

/// sRGB electro-optical transfer function (gamma decode to linear).
double _srgbEOTF(double v) {
  if (v <= _kSrgbLinearThreshold) {
    return v / _kSrgbLinearSlope;
  }
  return math
      .pow((v + _kSrgbEncodedOffset) / _kSrgbEncodedDivisor, _kSrgbGamma)
      .toDouble();
}

/// sRGB opto-electronic transfer function (linear to gamma encode).
double _srgbOETF(double v) {
  if (v <= _kSrgbLinearToEncodedThreshold) {
    return v * _kSrgbLinearSlope;
  }
  return _kSrgbEncodedDivisor * math.pow(v, 1.0 / _kSrgbGamma).toDouble() -
      _kSrgbEncodedOffset;
}

/// Extended versions that handle negative values by mirroring.
double _srgbEOTFExtended(double v) {
  return v < 0.0 ? -_srgbEOTF(-v) : _srgbEOTF(v);
}

double _srgbOETFExtended(double v) {
  return v < 0.0 ? -_srgbOETF(-v) : _srgbOETF(v);
}

/// Display P3 to sRGB 3x3 matrix in linear space.
/// M = sRGB_XYZ_to_RGB * P3_RGB_to_XYZ.
const List<double> _kP3ToSrgbLinear = <double>[
  1.2249401,
  -0.2249402,
  0.0,
  -0.0420569,
  1.0420571,
  0.0,
  -0.0196376,
  -0.0786507,
  1.0982884,
];

/// sRGB to Display P3 3x3 matrix in linear space (inverse of
/// [_kP3ToSrgbLinear]).
const List<double> _kSrgbToP3Linear = <double>[
  0.8224622,
  0.1775380,
  0.0,
  0.0331942,
  0.9668058,
  0.0,
  0.0170806,
  0.0723974,
  0.9105220,
];

/// Converts Display P3 (gamma-encoded) to extended sRGB (gamma-encoded).
/// Pipeline: EOTF(decode) -> 3x3 matrix -> OETF(encode).
class _P3ToSrgbTransform implements _ColorTransform {
  const _P3ToSrgbTransform();

  @override
  Color transform(Color color, ColorSpace resultColorSpace) {
    final rLin = _srgbEOTFExtended(color.r);
    final gLin = _srgbEOTFExtended(color.g);
    final bLin = _srgbEOTFExtended(color.b);

    final rOut = _kP3ToSrgbLinear[0] * rLin +
        _kP3ToSrgbLinear[1] * gLin +
        _kP3ToSrgbLinear[2] * bLin;
    final gOut = _kP3ToSrgbLinear[3] * rLin +
        _kP3ToSrgbLinear[4] * gLin +
        _kP3ToSrgbLinear[5] * bLin;
    final bOut = _kP3ToSrgbLinear[6] * rLin +
        _kP3ToSrgbLinear[7] * gLin +
        _kP3ToSrgbLinear[8] * bLin;

    return Color.from(
      alpha: color.a,
      red: _srgbOETFExtended(rOut),
      green: _srgbOETFExtended(gOut),
      blue: _srgbOETFExtended(bOut),
      colorSpace: resultColorSpace,
    );
  }
}

/// Converts sRGB (gamma-encoded) to Display P3 (gamma-encoded).
/// Pipeline: EOTF(decode) -> 3x3 matrix -> OETF(encode).
class _SrgbToP3Transform implements _ColorTransform {
  const _SrgbToP3Transform();

  @override
  Color transform(Color color, ColorSpace resultColorSpace) {
    final rLin = _srgbEOTFExtended(color.r);
    final gLin = _srgbEOTFExtended(color.g);
    final bLin = _srgbEOTFExtended(color.b);

    final rOut = _kSrgbToP3Linear[0] * rLin +
        _kSrgbToP3Linear[1] * gLin +
        _kSrgbToP3Linear[2] * bLin;
    final gOut = _kSrgbToP3Linear[3] * rLin +
        _kSrgbToP3Linear[4] * gLin +
        _kSrgbToP3Linear[5] * bLin;
    final bOut = _kSrgbToP3Linear[6] * rLin +
        _kSrgbToP3Linear[7] * gLin +
        _kSrgbToP3Linear[8] * bLin;

    return Color.from(
      alpha: color.a,
      red: _srgbOETFExtended(rOut),
      green: _srgbOETFExtended(gOut),
      blue: _srgbOETFExtended(bOut),
      colorSpace: resultColorSpace,
    );
  }
}

_ColorTransform _getColorTransform(ColorSpace source, ColorSpace destination) {
  switch (source) {
    case ColorSpace.sRGB:
      switch (destination) {
        case ColorSpace.sRGB:
          return const _IdentityColorTransform();
        case ColorSpace.extendedSRGB:
          return const _IdentityColorTransform();
        case ColorSpace.displayP3:
          return const _SrgbToP3Transform();
      }
    case ColorSpace.extendedSRGB:
      switch (destination) {
        case ColorSpace.sRGB:
          return const _ClampTransform(_IdentityColorTransform());
        case ColorSpace.extendedSRGB:
          return const _IdentityColorTransform();
        case ColorSpace.displayP3:
          return const _ClampTransform(_SrgbToP3Transform());
      }
    case ColorSpace.displayP3:
      switch (destination) {
        case ColorSpace.sRGB:
          return const _ClampTransform(_P3ToSrgbTransform());
        case ColorSpace.extendedSRGB:
          return const _P3ToSrgbTransform();
        case ColorSpace.displayP3:
          return const _IdentityColorTransform();
      }
  }
}
