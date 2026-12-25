import 'dart:math';

import 'package:flutter/foundation.dart';

typedef Shape = List<List<int>>;

/// Правила міні-гри: поле 10×20, сім фігур, прискорення кожні 10 ліній.
class BrickGame extends ChangeNotifier {
  BrickGame({Random? random}) : _random = random ?? Random() {
    restart();
  }

  static const columns = 10;
  static const rows = 20;

  static const _shapes = <Shape>[
    [
      [0, 0, 0, 0],
      [1, 1, 1, 1],
      [0, 0, 0, 0],
      [0, 0, 0, 0],
    ],
    [
      [1, 1],
      [1, 1],
    ],
    [
      [0, 1, 0],
      [1, 1, 1],
      [0, 0, 0],
    ],
    [
      [1, 0, 0],
      [1, 1, 1],
      [0, 0, 0],
    ],
    [
      [0, 0, 1],
      [1, 1, 1],
      [0, 0, 0],
    ],
    [
      [0, 1, 1],
      [1, 1, 0],
      [0, 0, 0],
    ],
    [
      [1, 1, 0],
      [0, 1, 1],
      [0, 0, 0],
    ],
  ];

  final Random _random;
  final _bag = <Shape>[];

  late List<List<bool>> _board;
  late Shape _piece;
  late Shape _next;
  int _x = 0;
  int _y = 0;

  int score = 0;
  int lines = 0;
  bool over = false;
  bool paused = false;

  int get speed => min(lines ~/ 10 + 1, 10);
  Duration get interval => Duration(milliseconds: 760 - speed * 65);
  Shape get next => _next;
  bool get _active => !over && !paused;

  /// Чи зафарбована клітинка: нерухомі цеглинки разом із фігурою.
  bool filled(int row, int column) {
    if (_board[row][column]) return true;
    final r = row - _y, c = column - _x;
    return r >= 0 && r < _piece.length && c >= 0 && c < _piece.length && _piece[r][c] == 1;
  }

  void restart() {
    _board = List.generate(rows, (_) => List.filled(columns, false));
    _bag.clear();
    score = 0;
    lines = 0;
    over = false;
    paused = false;
    _next = _draw();
    _spawn();
    notifyListeners();
  }

  void togglePause([bool? value]) {
    if (over) return;
    paused = value ?? !paused;
    notifyListeners();
  }

  void move(int dx) {
    if (!_active || !_fits(_piece, _x + dx, _y)) return;
    _x += dx;
    notifyListeners();
  }

  void rotate() {
    if (!_active) return;
    final n = _piece.length;
    final turned = List.generate(n, (r) => List.generate(n, (c) => _piece[n - 1 - c][r]));
    // Біля стінки фігуру трохи зсуваємо, щоб вона могла повернутися.
    for (final shift in const [0, -1, 1, -2, 2]) {
      if (!_fits(turned, _x + shift, _y)) continue;
      _piece = turned;
      _x += shift;
      notifyListeners();
      return;
    }
  }

  /// Крок униз: за таймером або кнопкою.
  void step() {
    if (!_active) return;
    if (_fits(_piece, _x, _y + 1)) {
      _y++;
    } else {
      _lock();
    }
    notifyListeners();
  }

  void drop() {
    if (!_active) return;
    while (_fits(_piece, _x, _y + 1)) {
      _y++;
      score += 1;
    }
    _lock();
    notifyListeners();
  }

  bool _fits(Shape shape, int x, int y) {
    for (var r = 0; r < shape.length; r++) {
      for (var c = 0; c < shape.length; c++) {
        if (shape[r][c] == 0) continue;
        final row = y + r, column = x + c;
        if (column < 0 || column >= columns || row >= rows) return false;
        if (row >= 0 && _board[row][column]) return false;
      }
    }
    return true;
  }

  void _lock() {
    for (var r = 0; r < _piece.length; r++) {
      for (var c = 0; c < _piece.length; c++) {
        if (_piece[r][c] == 0) continue;
        // Фігура застрягла вище поля — місця більше немає.
        if (_y + r < 0) {
          over = true;
          return;
        }
      }
    }
    for (var r = 0; r < _piece.length; r++) {
      for (var c = 0; c < _piece.length; c++) {
        if (_piece[r][c] == 1) _board[_y + r][_x + c] = true;
      }
    }
    final kept = _board.where((row) => row.contains(false)).toList();
    final cleared = rows - kept.length;
    if (cleared > 0) {
      score += const [0, 100, 300, 500, 800][cleared] * speed;
      lines += cleared;
      _board = [for (var i = 0; i < cleared; i++) List.filled(columns, false), ...kept];
    }
    _spawn();
  }

  void _spawn() {
    _piece = _next;
    _next = _draw();
    _x = (columns - _piece.length) ~/ 2;
    // Порожній верхній ряд «I» ховаємо над полем.
    _y = _piece.length == 4 ? -1 : 0;
    if (!_fits(_piece, _x, _y)) over = true;
  }

  /// «Мішечок» із семи фігур: жодна не зникає надовго.
  Shape _draw() {
    if (_bag.isEmpty) _bag.addAll([..._shapes]..shuffle(_random));
    return _bag.removeLast();
  }
}
