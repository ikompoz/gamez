// Logic tests for Knight's Tour.
//
// The shipped game had the rules right but only a 6×6 board, always from
// the corner, with no undo — one wrong move ended the tour for good — and
// no hint. These tests drive the real module.
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_87_knight_tour/logic.dart';

void main() {
  group('moving', () {
    test('a knight jumps two one way and one the other', () {
      final tour = KnightTour(5)..start(2, 2);

      expect(tour.reachable.toSet(), {
        (0, 1), (0, 3), (1, 0), (1, 4), (3, 0), (3, 4), (4, 1), (4, 3), //
      });
      expect(tour.move(3, 3), isFalse, reason: 'a diagonal step');
      expect(tour.move(0, 1), isTrue);
      expect(tour.orderOf(0, 1), 2);
    });

    test('a visited square cannot be landed on again', () {
      final tour = KnightTour(5)
        ..start(0, 0)
        ..move(1, 2);

      expect(tour.move(0, 0), isFalse);
    });

    test('undo takes back a move, and then the start', () {
      final tour = KnightTour(6)
        ..start(0, 0)
        ..move(1, 2);

      expect(tour.undo(), isTrue);
      expect(tour.knight, (0, 0));
      expect(tour.undo(), isTrue);
      expect(tour.started, isFalse);
      expect(tour.undo(), isFalse);
    });

    test('a knight with nowhere to go is stuck', () {
      // On a 5×5, (0,0) → (1,2) → (2,0) → ... a short run into a corner.
      final tour = KnightTour(5)..start(0, 0);
      while (tour.reachable.isNotEmpty) {
        // Always the last option: a poor strategy that soon sticks.
        final next = tour.reachable.last;
        tour.move(next.$1, next.$2);
      }
      expect(tour.isComplete || tour.isStuck, isTrue);
      expect(tour.isStuck, isTrue, reason: 'this run does not complete');
    });
  });

  group('where a tour can start', () {
    test('the colour rule matches a search on every square', () {
      for (final n in kTourSizes) {
        for (var r = 0; r < n; r++) {
          for (var c = 0; c < n; c++) {
            final tour = KnightTour(n);
            expect(
              tour.canStartOn(r, c),
              tour.tourExistsFrom(r, c),
              reason: '$n×$n ($r,$c)',
            );
          }
        }
      }
    });

    test('a 5×5 has 13 starting squares; a 6×6 all 36', () {
      int starts(int n) => [
        for (var r = 0; r < n; r++)
          for (var c = 0; c < n; c++)
            if (KnightTour(n).canStartOn(r, c)) 1,
      ].length;
      expect(starts(5), 13);
      expect(starts(6), 36);
    });

    test('a start on a square with no tour is refused', () {
      expect(KnightTour(5).start(0, 1), isFalse);
      expect(KnightTour(6).start(0, 1), isTrue);
    });
  });

  group('hints', () {
    test('hints alone complete a tour on both sizes', () {
      for (final n in kTourSizes) {
        final tour = KnightTour(n)..start(0, 0);
        while (!tour.isComplete) {
          expect(tour.hint(), isNotNull, reason: '$n at ${tour.visited}');
        }
        expect(tour.visited, n * n);
      }
    });

    test('a hint takes the moves already made into account', () {
      final tour = KnightTour(6)
        ..start(0, 0)
        ..move(2, 1);
      final next = tour.hint()!;

      expect(tour.path.take(2), [(0, 0), (2, 1)]);
      expect(tour.knight, next);
    });

    test('no hint when the tour cannot be finished from here', () {
      final tour = KnightTour(5)..start(0, 0);
      while (tour.reachable.isNotEmpty) {
        final next = tour.reachable.last;
        tour.move(next.$1, next.$2);
      }
      expect(tour.hint(), isNull);
    });
  });
}
