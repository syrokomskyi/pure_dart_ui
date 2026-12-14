import 'package:pure_dart_ui/pure_dart_ui.dart';
import 'package:test/test.dart';

const precisionErrorTolerance = 1e-4;

void main() {
  group('lerpDouble', () {
    test('returns null if and only if both inputs are null', () {
      expect(lerpDouble(null, null, 1.0), isNull);
      expect(lerpDouble(5.0, null, 0.25), isNotNull);
      expect(lerpDouble(null, 5.0, 0.25), isNotNull);
      expect(lerpDouble(5, null, 0.25), isNotNull);
      expect(lerpDouble(null, 5, 0.25), isNotNull);
    });

    test('treats a null input as zero when the other input is non-null', () {
      expect(
          lerpDouble(null, 10.0, 0.25), closeTo(2.5, precisionErrorTolerance));
      expect(
          lerpDouble(10.0, null, 0.25), closeTo(7.5, precisionErrorTolerance));
      expect(lerpDouble(null, 10, 0.25), closeTo(2.5, precisionErrorTolerance));
      expect(lerpDouble(10, null, 0.25), closeTo(7.5, precisionErrorTolerance));
    });

    test('handles interpolation values outside the unit interval', () {
      expect(
          lerpDouble(0.0, 10.0, -5.0), closeTo(-50.0, precisionErrorTolerance));
      expect(
          lerpDouble(10.0, 0.0, -5.0), closeTo(60.0, precisionErrorTolerance));
      expect(
          lerpDouble(0.0, 10.0, 5.0), closeTo(50.0, precisionErrorTolerance));
      expect(
          lerpDouble(10.0, 0.0, 5.0), closeTo(-40.0, precisionErrorTolerance));
    });

    test('returns exact endpoints at zero and one', () {
      expect(lerpDouble(2.0, 10.0, 0.0), 2.0);
      expect(lerpDouble(10.0, 2.0, 0.0), 10.0);
      expect(lerpDouble(2.0, 10.0, 1.0), 10.0);
      expect(lerpDouble(10.0, 2.0, 1.0), 2.0);
    });

    test('preserves the input value when begin and end are equal', () {
      expect(lerpDouble(10.0, 10.0, 5.0), 10.0);
      expect(lerpDouble(10.0, 10.0, double.nan), 10.0);
      expect(lerpDouble(10.0, 10.0, double.infinity), 10.0);
      expect(lerpDouble(double.nan, double.nan, 5.0), isNaN);
      expect(
          lerpDouble(double.infinity, double.infinity, 5.0), double.infinity);
      expect(lerpDouble(-double.infinity, -double.infinity, 5.0),
          -double.infinity);
    });

    test('throws when values or interpolation factor are not finite', () {
      expect(() => lerpDouble(0.0, 10.0, double.nan),
          throwsA(isA<AssertionError>()));
      expect(() => lerpDouble(0.0, 10.0, double.infinity),
          throwsA(isA<AssertionError>()));
      expect(() => lerpDouble(double.nan, 10.0, 5.0),
          throwsA(isA<AssertionError>()));
      expect(() => lerpDouble(0.0, double.nan, 5.0),
          throwsA(isA<AssertionError>()));
      expect(() => lerpDouble(double.infinity, 10.0, 5.0),
          throwsA(isA<AssertionError>()));
      expect(() => lerpDouble(0.0, double.infinity, 5.0),
          throwsA(isA<AssertionError>()));
    });

    test('preserves Flutter behavior for very large values', () {
      expect(lerpDouble(10.0, 1.0e30, 1.0e-29),
          closeTo(20.0, precisionErrorTolerance));
      expect(lerpDouble(10.0, 1.0e30, 0.5),
          closeTo(5.0e29, precisionErrorTolerance));
    });
  });

  group('clampDouble', () {
    test('clamps below and above the range', () {
      expect(clampDouble(-1, 0, 10), 0);
      expect(clampDouble(11, 0, 10), 10);
      expect(clampDouble(5, 0, 10), 5);
    });

    test('follows Flutter NaN behavior', () {
      expect(clampDouble(double.nan, 0, 10), 10);
    });
  });
}
