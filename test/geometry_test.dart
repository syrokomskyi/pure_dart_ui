import 'dart:math' as math show sqrt;
import 'dart:math' show pi;

import 'package:pure_dart_ui/pure_dart_ui.dart';
import 'package:test/test.dart';

void main() {
  group('OffsetBase comparisons', () {
    test('partial ordering operators match Flutter edge semantics', () {
      expect(const Offset(0, 0) >= const Offset(0, -1), isTrue);
      expect(const Offset(0, 0) >= const Offset(-1, 0), isTrue);
      expect(const Offset(0, 0) >= const Offset(-1, -1), isTrue);
      expect(const Offset(0, 0) >= const Offset(0, 0), isTrue);
      expect(const Offset(0, 0) >= const Offset(0, double.nan), isFalse);
      expect(const Offset(0, 0) >= const Offset(double.nan, 0), isFalse);
      expect(const Offset(0, 0) >= const Offset(10, -10), isFalse);

      expect(const Offset(0, 0) <= const Offset(0, 1), isTrue);
      expect(const Offset(0, 0) <= const Offset(1, 0), isTrue);
      expect(const Offset(0, 0) <= const Offset(0, 0), isTrue);
      expect(const Offset(0, 0) <= const Offset(0, double.nan), isFalse);
      expect(const Offset(0, 0) <= const Offset(double.nan, 0), isFalse);
      expect(const Offset(0, 0) <= const Offset(10, -10), isFalse);

      expect(const Offset(0, 0) > const Offset(-1, -1), isTrue);
      expect(const Offset(0, 0) > const Offset(0, -1), isFalse);
      expect(const Offset(0, 0) > const Offset(-1, 0), isFalse);
      expect(const Offset(0, 0) > const Offset(double.nan, -1), isFalse);

      expect(const Offset(0, 0) < const Offset(1, 1), isTrue);
      expect(const Offset(0, 0) < const Offset(0, 1), isFalse);
      expect(const Offset(0, 0) < const Offset(1, 0), isFalse);
      expect(const Offset(0, 0) < const Offset(double.nan, 1), isFalse);
    });
  });

  group('Offset', () {
    test('direction covers all quadrants and zero', () {
      expect(const Offset(0.0, 0.0).direction, 0.0);
      expect(const Offset(0.0, 1.0).direction, pi / 2.0);
      expect(const Offset(0.0, -1.0).direction, -pi / 2.0);
      expect(const Offset(1.0, 0.0).direction, 0.0);
      expect(const Offset(1.0, 1.0).direction, pi / 4.0);
      expect(const Offset(1.0, -1.0).direction, -pi / 4.0);
      expect(const Offset(-1.0, 0.0).direction, pi);
      expect(const Offset(-1.0, 1.0).direction, pi * 3.0 / 4.0);
      expect(const Offset(-1.0, -1.0).direction, -pi * 3.0 / 4.0);
    });

    test('fromDirection matches polar coordinate conversion', () {
      expect(Offset.fromDirection(0.0, 0.0), const Offset(0.0, 0.0));
      expect(Offset.fromDirection(pi / 2.0).dx, closeTo(0.0, 1e-12));
      expect(Offset.fromDirection(pi / 2.0).dy, 1.0);
      expect(Offset.fromDirection(-pi / 2.0).dx, closeTo(0.0, 1e-12));
      expect(Offset.fromDirection(-pi / 2.0).dy, -1.0);
      expect(Offset.fromDirection(0.0), const Offset(1.0, 0.0));
      expect(Offset.fromDirection(pi / 4.0).dx,
          closeTo(1.0 / math.sqrt(2.0), 1e-12));
      expect(Offset.fromDirection(pi / 4.0).dy,
          closeTo(1.0 / math.sqrt(2.0), 1e-12));
      expect(Offset.fromDirection(pi).dx, -1.0);
      expect(Offset.fromDirection(pi).dy, closeTo(0.0, 1e-12));
      expect(
          Offset.fromDirection(pi / 6, 2.0).dx, closeTo(math.sqrt(3.0), 1e-12));
      expect(Offset.fromDirection(pi / 6, 2.0).dy, closeTo(1.0, 1e-12));
    });

    test('lerp uses zero for a missing side', () {
      expect(Offset.lerp(null, null, 0.5), isNull);
      expect(Offset.lerp(const Offset(2, 4), null, 0.5), const Offset(1, 2));
      expect(Offset.lerp(null, const Offset(2, 4), 0.5), const Offset(1, 2));
      expect(Offset.lerp(const Offset(0, 0), const Offset(2, 4), 0.5),
          const Offset(1, 2));
    });
  });

  group('Size', () {
    test('aspectRatio handles zero and negative dimensions like Flutter', () {
      expect(const Size(0.0, 0.0).aspectRatio, 0.0);
      expect(const Size(0.0, 1.0).aspectRatio, 0.0);
      expect(const Size(0.0, -1.0).aspectRatio, -0.0);
      expect(const Size(1.0, 0.0).aspectRatio, double.infinity);
      expect(const Size(1.0, 1.0).aspectRatio, 1.0);
      expect(const Size(1.0, -1.0).aspectRatio, -1.0);
      expect(const Size(-1.0, 0.0).aspectRatio, -double.infinity);
      expect(const Size(-1.0, 1.0).aspectRatio, -1.0);
      expect(const Size(-1.0, -1.0).aspectRatio, 1.0);
      expect(const Size(3.0, 4.0).aspectRatio, 3.0 / 4.0);
    });

    test('geometric accessors and containment use the origin contract', () {
      const size = Size(100, 50);
      const origin = Offset(10, 20);

      expect(size.topLeft(origin), const Offset(10, 20));
      expect(size.center(origin), const Offset(60, 45));
      expect(size.bottomRight(origin), const Offset(110, 70));
      expect(size.contains(const Offset(0, 0)), isTrue);
      expect(size.contains(const Offset(99.9, 49.9)), isTrue);
      expect(size.contains(const Offset(100, 50)), isFalse);
    });

    test('lerp uses zero for a missing side', () {
      expect(Size.lerp(null, null, 0.5), isNull);
      expect(Size.lerp(const Size(2, 4), null, 0.5), const Size(1, 2));
      expect(Size.lerp(null, const Size(2, 4), 0.5), const Size(1, 2));
      expect(
          Size.lerp(const Size(0, 0), const Size(2, 4), 0.5), const Size(1, 2));
    });
  });

  group('Rect', () {
    test('constructors produce the expected edges', () {
      const ltrb = Rect.fromLTRB(1.0, 3.0, 5.0, 7.0);
      expect(ltrb.left, 1.0);
      expect(ltrb.top, 3.0);
      expect(ltrb.right, 5.0);
      expect(ltrb.bottom, 7.0);

      const ltwh = Rect.fromLTWH(1.0, 3.0, 5.0, 7.0);
      expect(ltwh.right, 6.0);
      expect(ltwh.bottom, 10.0);

      final centered = Rect.fromCenter(
          center: const Offset(1.0, 3.0), width: 5.0, height: 7.0);
      expect(centered.left, -1.5);
      expect(centered.top, -0.5);
      expect(centered.right, 3.5);
      expect(centered.bottom, 6.5);

      final points = Rect.fromPoints(const Offset(5, 1), const Offset(2, 8));
      expect(points, const Rect.fromLTRB(2, 1, 5, 8));
    });

    test('intersection, expansion, overlap, and containment', () {
      const r1 = Rect.fromLTRB(0.0, 0.0, 100.0, 100.0);
      const r2 = Rect.fromLTRB(50.0, 50.0, 200.0, 200.0);

      expect(r1.intersect(r2), const Rect.fromLTRB(50.0, 50.0, 100.0, 100.0));
      expect(
          r1.expandToInclude(r2), const Rect.fromLTRB(0.0, 0.0, 200.0, 200.0));
      expect(r1.overlaps(r2), isTrue);
      expect(r1.overlaps(const Rect.fromLTRB(100, 100, 200, 200)), isFalse);
      expect(r1.contains(const Offset(99.9, 99.9)), isTrue);
      expect(r1.contains(const Offset(100, 100)), isFalse);
    });

    test('lerp scales from or to zero when one side is null', () {
      const rect = Rect.fromLTRB(2, 4, 6, 8);

      expect(Rect.lerp(null, null, 0.5), isNull);
      expect(Rect.lerp(rect, null, 0.5), const Rect.fromLTRB(1, 2, 3, 4));
      expect(Rect.lerp(null, rect, 0.5), const Rect.fromLTRB(1, 2, 3, 4));
      expect(Rect.lerp(Rect.zero, rect, 0.5), const Rect.fromLTRB(1, 2, 3, 4));
    });

    test('toString uses the Flutter representation', () {
      const rect = Rect.fromLTRB(1.0, 3.0, 5.0, 7.0);

      expect(rect.toString(), 'Rect.fromLTRB(1.0, 3.0, 5.0, 7.0)');
    });
  });
}
