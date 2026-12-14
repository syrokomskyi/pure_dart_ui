import 'package:pure_dart_ui/pure_dart_ui.dart';
import 'package:test/test.dart';

/// Behavioral coverage for the Flutter-primitives port. The reference
/// semantics are Flutter's own, so the expectations are specification-level.
void main() {
  group('lerpDouble', () {
    test('endpoints', () {
      expect(lerpDouble(2, 10, 0), 2);
      expect(lerpDouble(2, 10, 1), 10);
    });

    test('midpoint', () {
      expect(lerpDouble(2, 10, 0.5), 6);
    });

    test('extrapolation beyond 1', () {
      expect(lerpDouble(0, 10, 1.5), 15);
    });

    test('nulls are treated as zero', () {
      expect(lerpDouble(null, 10, 0.5), 5);
      expect(lerpDouble(10, null, 0.5), 5);
    });

    test('equal values short-circuit', () {
      expect(lerpDouble(7, 7, 0.3), 7);
    });
  });

  group('Offset', () {
    test('construction exposes dx and dy', () {
      const o = Offset(3, 4);
      expect(o.dx, 3);
      expect(o.dy, 4);
    });

    test('zero constant', () {
      expect(Offset.zero.dx, 0);
      expect(Offset.zero.dy, 0);
    });

    test('addition and subtraction', () {
      const a = Offset(1, 2);
      const b = Offset(10, 20);
      expect(a + b, const Offset(11, 22));
      expect(b - a, const Offset(9, 18));
    });

    test('distance of 3-4-5 triangle', () {
      const o = Offset(3, 4);
      expect(o.distance, 5);
    });
  });

  group('Size', () {
    test('width and height', () {
      const s = Size(100, 50);
      expect(s.width, 100);
      expect(s.height, 50);
    });

    test('aspectRatio', () {
      const s = Size(100, 50);
      expect(s.aspectRatio, 2);
    });
  });

  group('Rect', () {
    test('fromLTWB geometry', () {
      const r = Rect.fromLTWH(10, 20, 100, 50);
      expect(r.left, 10);
      expect(r.top, 20);
      expect(r.width, 100);
      expect(r.height, 50);
      expect(r.right, 110);
      expect(r.bottom, 70);
    });

    test('center', () {
      const r = Rect.fromLTWH(0, 0, 100, 50);
      expect(r.center, const Offset(50, 25));
    });

    test('contains interior point', () {
      const r = Rect.fromLTWH(0, 0, 100, 50);
      expect(r.contains(const Offset(50, 25)), isTrue);
      expect(r.contains(const Offset(200, 25)), isFalse);
    });
  });

  group('Color', () {
    test('channel extraction', () {
      const c = Color(0xFF112233);
      expect(c.alpha, 0xFF);
      expect(c.red, 0x11);
      expect(c.green, 0x22);
      expect(c.blue, 0x33);
    });

    test('withOpacity scales alpha', () {
      const c = Color(0xFF112233);
      final half = c.withOpacity(0.5);
      expect(half.alpha, closeTo(128, 1));
      expect(half.red, c.red);
    });
  });
}
