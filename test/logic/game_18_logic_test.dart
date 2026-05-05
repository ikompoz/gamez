// Tests for Battleship core logic.
import 'package:flutter_test/flutter_test.dart';

const int _size = 10;

enum CellState { empty, ship, hit, miss }

class Pos {
  final int r, c;
  bool hit;
  Pos(this.r, this.c) : hit = false;
  @override
  bool operator ==(Object other) => other is Pos && other.r == r && other.c == c;
  @override
  int get hashCode => r * 10 + c;
}

class Ship {
  final List<Pos> cells;
  Ship(this.cells);
  bool get sunk => cells.every((p) => p.hit);
}

List<List<CellState>> emptyGrid() =>
    List.generate(_size, (_) => List.filled(_size, CellState.empty));

bool canFireAt(List<List<CellState>> grid, int r, int c) {
  final cell = grid[r][c];
  return cell != CellState.hit && cell != CellState.miss;
}

List<Pos> neighbours(int r, int c) {
  final result = <Pos>[];
  for (final d in [[-1, 0], [1, 0], [0, -1], [0, 1]]) {
    final nr = r + d[0];
    final nc = c + d[1];
    if (nr >= 0 && nr < _size && nc >= 0 && nc < _size) {
      result.add(Pos(nr, nc));
    }
  }
  return result;
}

void main() {
  group('Battleship – canFireAt', () {
    test('can fire at empty cell', () {
      final grid = emptyGrid();
      expect(canFireAt(grid, 0, 0), true);
    });

    test('can fire at ship cell', () {
      final grid = emptyGrid();
      grid[3][3] = CellState.ship;
      expect(canFireAt(grid, 3, 3), true);
    });

    test('cannot fire at already-hit cell', () {
      final grid = emptyGrid();
      grid[2][2] = CellState.hit;
      expect(canFireAt(grid, 2, 2), false);
    });

    test('cannot fire at miss cell', () {
      final grid = emptyGrid();
      grid[5][5] = CellState.miss;
      expect(canFireAt(grid, 5, 5), false);
    });
  });

  group('Battleship – Ship.sunk', () {
    test('ship not sunk when no cells hit', () {
      final ship = Ship([Pos(0, 0), Pos(0, 1), Pos(0, 2)]);
      expect(ship.sunk, false);
    });

    test('ship not sunk when partially hit', () {
      final cells = [Pos(0, 0), Pos(0, 1), Pos(0, 2)];
      cells[0].hit = true;
      expect(Ship(cells).sunk, false);
    });

    test('ship sunk when all cells hit', () {
      final cells = [Pos(0, 0), Pos(0, 1)];
      cells[0].hit = true;
      cells[1].hit = true;
      expect(Ship(cells).sunk, true);
    });
  });

  group('Battleship – neighbours', () {
    test('centre cell has 4 neighbours', () {
      expect(neighbours(5, 5).length, 4);
    });

    test('corner cell has 2 neighbours', () {
      expect(neighbours(0, 0).length, 2);
    });

    test('edge cell has 3 neighbours', () {
      expect(neighbours(0, 5).length, 3);
    });
  });

  group('Battleship – all ships sunk', () {
    test('game over when all ships sunk', () {
      final cells = [Pos(1, 1)];
      cells[0].hit = true;
      final ships = [Ship(cells)];
      expect(ships.every((s) => s.sunk), true);
    });

    test('not over when one ship survives', () {
      final s1 = Ship([Pos(0, 0)]);
      s1.cells[0].hit = true;
      final s2 = Ship([Pos(9, 9)]);
      expect([s1, s2].every((s) => s.sunk), false);
    });
  });
}
