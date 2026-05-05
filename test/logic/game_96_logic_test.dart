// Tests for Spatial Rotate game logic.
import 'package:flutter_test/flutter_test.dart';

typedef Shape = List<List<bool>>;

Shape rotate90(Shape s) {
  final rows = s.length;
  final cols = s[0].length;
  // Rotated shape: rows=cols, cols=rows
  return List.generate(cols, (r) => List.generate(rows, (c) => s[rows - 1 - c][r]));
}

Shape mirror(Shape s) {
  return s.map((row) => row.reversed.toList()).toList();
}

bool shapesEqual(Shape a, Shape b) {
  if (a.length != b.length) { return false; }
  for (int r = 0; r < a.length; r++) {
    if (a[r].length != b[r].length) { return false; }
    for (int c = 0; c < a[r].length; c++) {
      if (a[r][c] != b[r][c]) { return false; }
    }
  }
  return true;
}

// Check if shapeB is a rotation or mirror-rotation of shapeA
bool isSameShapeFamily(Shape a, Shape b) {
  Shape current = a;
  for (int i = 0; i < 4; i++) {
    if (shapesEqual(current, b)) { return true; }
    if (shapesEqual(mirror(current), b)) { return true; }
    current = rotate90(current);
  }
  return false;
}

void main() {
  final lShape = [
    [true, false],
    [true, false],
    [true, true],
    [false, false],
  ];

  group('SpatialRotate – rotate90', () {
    test('rotate identity 4 times returns original', () {
      Shape s = lShape;
      for (int i = 0; i < 4; i++) {
        s = rotate90(s);
      }
      expect(shapesEqual(s, lShape), true);
    });

    test('single rotation changes shape', () {
      final rotated = rotate90(lShape);
      expect(shapesEqual(rotated, lShape), false);
    });

    test('90-degree rotation of 2x2', () {
      final s = [[true, false], [false, true]];
      final r = rotate90(s);
      // original:  [[T,F],[F,T]]
      // rotated90: [[F,T],[T,F]]
      expect(r[0][0], false);
      expect(r[0][1], true);
      expect(r[1][0], true);
      expect(r[1][1], false);
    });
  });

  group('SpatialRotate – mirror', () {
    test('mirror flips each row', () {
      final s = [[true, false, false]];
      final m = mirror(s);
      expect(m[0][0], false);
      expect(m[0][2], true);
    });

    test('mirroring twice restores original', () {
      expect(shapesEqual(mirror(mirror(lShape)), lShape), true);
    });
  });

  group('SpatialRotate – shapesEqual', () {
    test('identical shapes are equal', () {
      expect(shapesEqual(lShape, lShape), true);
    });

    test('different shapes are not equal', () {
      final other = [[false, true], [false, true], [true, true], [false, false]];
      expect(shapesEqual(lShape, other), false);
    });
  });

  group('SpatialRotate – isSameShapeFamily', () {
    test('rotated version is same family', () {
      final rotated = rotate90(lShape);
      expect(isSameShapeFamily(lShape, rotated), true);
    });

    test('mirrored version is same family', () {
      expect(isSameShapeFamily(lShape, mirror(lShape)), true);
    });

    test('completely different shape is not same family', () {
      final cross = [
        [false, true, false, false],
        [true, true, true, false],
        [false, true, false, false],
        [false, false, false, false],
      ];
      expect(isSameShapeFamily(lShape, cross), false);
    });
  });
}
