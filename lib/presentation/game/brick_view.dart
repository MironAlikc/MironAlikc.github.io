import 'dart:async';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/l10n/extra_strings.dart';
import '../../core/theme/app_theme.dart';
import '../widgets/responsive.dart';
import '../widgets/site_dialog.dart';
import 'brick_game.dart';

const _body = Color(0xFFE9EBEA);
const _ink = Color(0xFF1B211E);
const _lcd = Color(0xFFB4BFB2);

/// Міні-версія Cyber Brick у вікні поверх сторінки.
Future<void> showBrickGame(BuildContext context) => showSiteDialog(
  context,
  label: 'Cyber Brick',
  color: _body,
  ink: _ink,
  maxWidth: 440,
  child: const _BrickView(),
);

class _BrickView extends StatefulWidget {
  const _BrickView();

  @override
  State<_BrickView> createState() => _BrickViewState();
}

class _BrickViewState extends State<_BrickView> {
  final _game = BrickGame();
  late final AppLifecycleListener _lifecycle;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Вкладку сховали — гра чекає.
    _lifecycle = AppLifecycleListener(onHide: () => _game.togglePause(true));
    _schedule();
  }

  /// Новий таймер після кожного кроку: інтервал залежить від швидкості.
  void _schedule() {
    _timer = Timer(_game.interval, () {
      _game.step();
      _schedule();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _lifecycle.dispose();
    _game.dispose();
    super.dispose();
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    final held = event is KeyRepeatEvent;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowLeft) {
      _game.move(-1);
    } else if (key == LogicalKeyboardKey.arrowRight) {
      _game.move(1);
    } else if (key == LogicalKeyboardKey.arrowDown) {
      _game.step();
    } else if (key == LogicalKeyboardKey.arrowUp) {
      if (!held) _game.rotate();
    } else if (key == LogicalKeyboardKey.space && !_game.over && !_game.paused) {
      if (!held) _game.drop();
    } else if (event.physicalKey == PhysicalKeyboardKey.keyP) {
      if (!held) _game.togglePause();
    } else {
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    return Focus(
      autofocus: true,
      onKeyEvent: _onKey,
      child: LayoutBuilder(
        builder: (context, box) {
          final height = min(box.maxHeight, 760.0);
          // Заголовок 68, кнопки 150, відступи.
          final cell = min(
            (height - 250) / BrickGame.rows,
            (box.maxWidth - 132) / 10,
          ).clamp(9.0, 26.0);
          return MediaQuery.withNoTextScaling(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
              child: ListenableBuilder(
                listenable: _game,
                builder: (context, _) => Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        height: 36,
                        child: Semantics(
                          headingLevel: 2,
                          child: Text(
                            'Cyber Brick',
                            style: AppTheme.heading(size: 20, color: _ink, height: 1.6),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _screen(lang, cell),
                    const SizedBox(height: 14),
                    _buttons(lang),
                    if (!context.isMobile) const SizedBox(height: 10),
                    if (!context.isMobile)
                      Text(
                        X.gameKeys.of(lang),
                        textAlign: TextAlign.center,
                        style: AppTheme.body(
                          size: 13,
                          color: const Color(0xFF4B5450),
                          height: 1.35,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _screen(AppLang lang, double cell) {
    final stopped = _game.over || _game.paused;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: _lcd,
        border: Border.all(color: _ink, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size(cell * BrickGame.columns, cell * BrickGame.rows),
                painter: _BoardPainter(_game),
              ),
              if (stopped)
                Container(
                  width: cell * BrickGame.columns,
                  color: _ink,
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                  child: Column(
                    children: [
                      Text(
                        (_game.over ? X.gameOver : X.gamePaused).of(lang),
                        textAlign: TextAlign.center,
                        style: AppTheme.heading(size: 15, color: _lcd),
                      ),
                      const SizedBox(height: 12),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: _lcd,
                          foregroundColor: _ink,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                        ),
                        onPressed: _game.over ? _game.restart : _game.togglePause,
                        child: Text(
                          (_game.over ? X.gameAgain : X.gameResume).of(lang),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 72,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _stat(X.gameScore.of(lang), '${_game.score}'),
                _stat(X.gameLines.of(lang), '${_game.lines}'),
                _stat(X.gameSpeed.of(lang), '${_game.speed}'),
                Text(X.gameNext.of(lang), style: _label),
                const SizedBox(height: 6),
                CustomPaint(size: const Size(56, 28), painter: _NextPainter(_game.next)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static final _label = AppTheme.body(size: 11, weight: FontWeight.w700, color: _ink, height: 1.2);

  Widget _stat(String label, String value) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: _label),
        Text(
          value,
          style: AppTheme.body(size: 19, weight: FontWeight.w700, color: _ink, height: 1.25),
        ),
      ],
    ),
  );

  Widget _buttons(AppLang lang) {
    const yellow = Color(0xFFFFC91F);
    const blue = Color(0xFF2E8FE0);
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        children: [
          _PadButton(
            icon: Icons.arrow_left_rounded,
            label: X.gameLeft.of(lang),
            color: yellow,
            repeat: true,
            onPressed: () => _game.move(-1),
          ),
          _PadButton(
            icon: Icons.arrow_drop_down_rounded,
            label: X.gameDown.of(lang),
            color: yellow,
            repeat: true,
            onPressed: _game.step,
          ),
          _PadButton(
            icon: Icons.arrow_right_rounded,
            label: X.gameRight.of(lang),
            color: yellow,
            repeat: true,
            onPressed: () => _game.move(1),
          ),
          const SizedBox(width: 12),
          _PadButton(
            icon: Icons.keyboard_double_arrow_down_rounded,
            label: X.gameDrop.of(lang),
            color: blue,
            onPressed: _game.drop,
          ),
          _PadButton(
            icon: Icons.rotate_right_rounded,
            label: X.gameRotate.of(lang),
            color: blue,
            onPressed: _game.rotate,
          ),
          _PadButton(
            icon: _game.paused ? Icons.play_arrow_rounded : Icons.pause_rounded,
            label: (_game.paused ? X.gameResume : X.gamePause).of(lang),
            color: const Color(0xFFC9CFCC),
            onPressed: _game.togglePause,
          ),
        ],
      ),
    );
  }
}

/// Кругла кнопка гри. Реагує на дотик одразу, а [repeat] повторює дію, поки тримають.
class _PadButton extends StatefulWidget {
  const _PadButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onPressed,
    this.repeat = false,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onPressed;
  final bool repeat;

  @override
  State<_PadButton> createState() => _PadButtonState();
}

class _PadButtonState extends State<_PadButton> {
  Timer? _timer;
  bool _down = false;

  void _press() {
    setState(() => _down = true);
    widget.onPressed();
    if (!widget.repeat) return;
    _timer = Timer(const Duration(milliseconds: 260), () {
      _timer = Timer.periodic(const Duration(milliseconds: 70), (_) => widget.onPressed());
    });
  }

  void _release() {
    _timer?.cancel();
    if (mounted) setState(() => _down = false);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.label,
      onTap: widget.onPressed,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          excludeFromSemantics: true,
          onTapDown: (_) => _press(),
          onTapUp: (_) => _release(),
          onTapCancel: _release,
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: AnimatedScale(
              scale: _down ? 0.9 : 1,
              duration: const Duration(milliseconds: 80),
              child: Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(color: widget.color, shape: BoxShape.circle),
                child: Icon(widget.icon, size: 34, color: _ink),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Цеглинка LCD-екрана: рамка й темний центр.
void _brick(Canvas canvas, double x, double y, double cell, {required bool on}) {
  final paint = Paint()..color = on ? _ink : const Color(0x1A1B211E);
  final rect = Rect.fromLTWH(x, y, cell, cell).deflate(cell * 0.07);
  canvas
    ..drawRect(
      rect.deflate(cell * 0.05),
      Paint()
        ..color = paint.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = cell * 0.1,
    )
    ..drawRect(rect.deflate(cell * 0.2), paint);
}

class _BoardPainter extends CustomPainter {
  _BoardPainter(this.game) : super(repaint: game);

  final BrickGame game;

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / BrickGame.columns;
    for (var r = 0; r < BrickGame.rows; r++) {
      for (var c = 0; c < BrickGame.columns; c++) {
        _brick(canvas, c * cell, r * cell, cell, on: game.filled(r, c));
      }
    }
  }

  @override
  bool shouldRepaint(_BoardPainter oldDelegate) => true;
}

class _NextPainter extends CustomPainter {
  _NextPainter(this.shape);

  final Shape shape;

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / 4;
    final top = shape.length == 4 ? 1 : 0;
    for (var r = 0; r < 2; r++) {
      for (var c = 0; c < 4; c++) {
        final on = r + top < shape.length && c < shape.length && shape[r + top][c] == 1;
        if (on) _brick(canvas, c * cell, r * cell, cell, on: true);
      }
    }
  }

  @override
  bool shouldRepaint(_NextPainter oldDelegate) => oldDelegate.shape != shape;
}
