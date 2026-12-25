import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:miron_studio/presentation/game/brick_game.dart';

int bricks(BrickGame game) {
  var count = 0;
  for (var r = 0; r < BrickGame.rows; r++) {
    for (var c = 0; c < BrickGame.columns; c++) {
      if (game.filled(r, c)) count++;
    }
  }
  return count;
}

void main() {
  test('фігура не виходить за стінки й дно', () {
    final game = BrickGame(random: Random(1));
    for (var i = 0; i < 30; i++) {
      game.move(-1);
    }
    expect(bricks(game), 4);
    game.drop();
    expect(bricks(game), 8);
  });

  test('на паузі нічого не рухається', () {
    final game = BrickGame(random: Random(1))..togglePause();
    game
      ..drop()
      ..step();
    expect(game.score, 0);
    expect(bricks(game), 4);
  });

  test('гра завершується й починається знову', () {
    final game = BrickGame(random: Random(1));
    for (var i = 0; i < 60 && !game.over; i++) {
      game.drop();
    }
    expect(game.over, isTrue);
    game.restart();
    expect((game.over, game.score, game.lines), (false, 0, 0));
  });

  test('випадкова гра: зниклі лінії рахуються правильно', () {
    final random = Random(7);
    var cleared = 0;
    for (var seed = 0; seed < 200; seed++) {
      final game = BrickGame(random: Random(seed));
      var placed = 0;
      while (!game.over) {
        for (var i = random.nextInt(4); i > 0; i--) {
          game.rotate();
        }
        final dx = random.nextInt(11) - 5;
        for (var i = 0; i < dx.abs(); i++) {
          game.move(dx.sign);
        }
        game.drop();
        placed++;
        // Нерухомі цеглинки + поточна фігура.
        if (!game.over) expect(bricks(game), placed * 4 - game.lines * 10 + 4);
      }
      cleared += game.lines;
    }
    expect(cleared, greaterThan(0));
  });
}
