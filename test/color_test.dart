// ignore_for_file: deprecated_member_use

import 'package:pure_dart_ui/pure_dart_ui.dart';
import 'package:test/test.dart';

class _ColorMatcher extends Matcher {
  _ColorMatcher(this._target, this._threshold);

  final Color _target;
  final double _threshold;

  @override
  Description describe(Description description) {
    return description.add(
      'matches color "$_target" with threshold "$_threshold".',
    );
  }

  @override
  bool matches(dynamic item, Map<dynamic, dynamic> matchState) {
    return item is Color &&
        item.colorSpace == _target.colorSpace &&
        (item.a - _target.a).abs() <= _threshold &&
        (item.r - _target.r).abs() <= _threshold &&
        (item.g - _target.g).abs() <= _threshold &&
        (item.b - _target.b).abs() <= _threshold;
  }
}

Matcher colorMatches(Color color, {double threshold = 1 / 255}) {
  return _ColorMatcher(color, threshold);
}

void main() {
  group('Color Flutter 3.50 component model', () {
    test('Color.from exposes double channels and sRGB by default', () {
      const color = Color.from(alpha: 0.1, red: 0.2, green: 0.3, blue: 0.4);

      expect(color.a, 0.1);
      expect(color.r, 0.2);
      expect(color.g, 0.3);
      expect(color.b, 0.4);
      expect(color.colorSpace, ColorSpace.sRGB);
    });

    test('legacy integer accessors are derived from the floating channels', () {
      const color = Color.from(alpha: 0.1, red: 0.2, green: 0.3, blue: 0.4);

      expect(color.alpha, 26);
      expect(color.red, 51);
      expect(color.green, 77);
      expect(color.blue, 102);
      expect(color.value, 0x1a334d66);
      expect(color.toARGB32(), 0x1a334d66);
    });

    test('integer constructors preserve their legacy channel semantics', () {
      const color = Color(0xffeeddcc);

      expect(color.alpha, 0xff);
      expect(color.red, 0xee);
      expect(color.green, 0xdd);
      expect(color.blue, 0xcc);
      expect(color.colorSpace, ColorSpace.sRGB);
    });

    test('withValues updates only requested components', () {
      const color = Color.from(alpha: 0.1, red: 0.2, green: 0.3, blue: 0.4);
      final updated = color.withValues(alpha: 0.9, blue: 0.8);

      expect(updated.a, 0.9);
      expect(updated.r, 0.2);
      expect(updated.g, 0.3);
      expect(updated.b, 0.8);
      expect(updated.colorSpace, ColorSpace.sRGB);
    });

    test('equality and hashCode include color space', () {
      const srgb = Color.from(alpha: 1, red: 1, green: 0, blue: 0);
      const p3 = Color.from(
        alpha: 1,
        red: 1,
        green: 0,
        blue: 0,
        colorSpace: ColorSpace.displayP3,
      );

      expect(srgb, isNot(p3));
      expect(srgb.hashCode, isNot(p3.hashCode));
    });

    test('subclass overriding value still drives legacy channel accessors', () {
      const color = DynamicColorClass(0xF0E0D0C0);

      expect(color.value, 0xF0E0D0C0);
      expect(color.red, 0xE0);
    });
  });

  group('ColorSpace conversion', () {
    test('display P3 red converts to extended sRGB without clamping', () {
      const p3 = Color.from(
        alpha: 1,
        red: 1,
        green: 0,
        blue: 0,
        colorSpace: ColorSpace.displayP3,
      );
      final srgb = p3.withValues(colorSpace: ColorSpace.extendedSRGB);

      expect(srgb.a, 1.0);
      expect(srgb.r, closeTo(1.0931, 1e-4));
      expect(srgb.g, closeTo(-0.22684034705162098, 1e-4));
      expect(srgb.b, closeTo(-0.15007957816123998, 1e-4));
      expect(srgb.colorSpace, ColorSpace.extendedSRGB);
    });

    test('display P3 red clamps when converting to sRGB', () {
      const p3 = Color.from(
        alpha: 1,
        red: 1,
        green: 0,
        blue: 0,
        colorSpace: ColorSpace.displayP3,
      );
      final srgb = p3.withValues(colorSpace: ColorSpace.sRGB);

      expect(
          srgb,
          colorMatches(const Color.from(alpha: 1, red: 1, green: 0, blue: 0),
              threshold: 1e-4));
      expect(srgb.colorSpace, ColorSpace.sRGB);
    });

    test('extended sRGB converts back to display P3 with clamping', () {
      const srgb = Color.from(
        alpha: 1,
        red: 1.0931,
        green: -0.2268,
        blue: -0.1501,
        colorSpace: ColorSpace.extendedSRGB,
      );
      final p3 = srgb.withValues(colorSpace: ColorSpace.displayP3);

      expect(p3.a, 1.0);
      expect(p3.r, closeTo(1, 1e-4));
      expect(p3.g, closeTo(0, 1e-4));
      expect(p3.b, closeTo(0, 1e-4));
      expect(p3.colorSpace, ColorSpace.displayP3);
    });
  });

  group('Color interpolation and blending', () {
    test('lerp keeps the color space when both colors share it', () {
      expect(
        Color.lerp(
          const Color.from(
              alpha: 1,
              red: 0,
              green: 0,
              blue: 0,
              colorSpace: ColorSpace.displayP3),
          const Color.from(
              alpha: 1,
              red: 1,
              green: 0,
              blue: 0,
              colorSpace: ColorSpace.displayP3),
          0.2,
        ),
        const Color.from(
            alpha: 1,
            red: 0.2,
            green: 0,
            blue: 0,
            colorSpace: ColorSpace.displayP3),
      );
    });

    test('lerp converts mixed color spaces to display P3', () {
      const srgbRed = Color.from(alpha: 1, red: 1, green: 0, blue: 0);
      const p3Green = Color.from(
        alpha: 1,
        red: 0,
        green: 1,
        blue: 0,
        colorSpace: ColorSpace.displayP3,
      );

      final result = Color.lerp(srgbRed, p3Green, 0.5)!;
      final srgbRedAsP3 = srgbRed.withValues(colorSpace: ColorSpace.displayP3);
      final expected = Color.from(
        alpha: (srgbRedAsP3.a + p3Green.a) / 2,
        red: (srgbRedAsP3.r + p3Green.r) / 2,
        green: (srgbRedAsP3.g + p3Green.g) / 2,
        blue: (srgbRedAsP3.b + p3Green.b) / 2,
        colorSpace: ColorSpace.displayP3,
      );

      expect(result.colorSpace, ColorSpace.displayP3);
      expect(result, colorMatches(expected, threshold: 1e-4));
    });

    test('lerp clamps extrapolated channels like Flutter', () {
      expect(
        Color.lerp(const Color(0x00000000), const Color(0xFFFFFFFF), -0.1),
        const Color(0x00000000),
      );
      expect(
        Color.lerp(const Color(0x00000000), const Color(0xFFFFFFFF), 1.1),
        const Color(0xFFFFFFFF),
      );
    });

    test('alphaBlend uses floating point compositing and keeps color space',
        () {
      expect(
        Color.alphaBlend(const Color(0xFFFFFFFF), const Color(0x00000000)),
        const Color(0xFFFFFFFF),
      );
      expect(
        Color.alphaBlend(const Color(0x80808080), const Color(0xFFFFFFFF)),
        colorMatches(const Color(0xFFBFBFBF)),
      );
      expect(
        Color.alphaBlend(
          const Color.from(
              alpha: 0.5,
              red: 1,
              green: 1,
              blue: 1,
              colorSpace: ColorSpace.displayP3),
          const Color.from(
              alpha: 1,
              red: 0,
              green: 0,
              blue: 0,
              colorSpace: ColorSpace.displayP3),
        ),
        const Color.from(
            alpha: 1,
            red: 0.5,
            green: 0.5,
            blue: 0.5,
            colorSpace: ColorSpace.displayP3),
      );
    });
  });

  group('Color luminance and text representation', () {
    test('computeLuminance uses the floating point channels', () {
      const lightGray = Color(0xFF333333);
      const brightRed = Color(0xFFFF3B30);

      expect(lightGray.computeLuminance(), 0.033104766570885055);
      expect(brightRed.computeLuminance(), 0.24601329637099723);
    });

    test('toString follows the Flutter floating component representation', () {
      const color = Color.from(alpha: 1, red: 1, green: 0, blue: 0);

      expect(
        color.toString(),
        'Color(alpha: 1.0000, red: 1.0000, green: 0.0000, blue: 0.0000, colorSpace: ColorSpace.sRGB)',
      );
    });
  });
}

class DynamicColorClass extends Color {
  const DynamicColorClass(int newValue)
      : _newValue = newValue,
        super(0);

  final int _newValue;

  @override
  int get value => _newValue;
}
