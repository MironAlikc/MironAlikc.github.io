import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/l10n/extra_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../data/studio_apps.dart';
import 'app_details.dart';
import 'phone_frame.dart';

/// Телефони по колу: один спереду, два позаду. Гортається пальцем, мишею,
/// тачпадом, кнопками або кліком по сусідньому телефону.
class PhoneCarousel extends StatefulWidget {
  const PhoneCarousel({
    super.key,
    required this.apps,
    required this.frontWidth,
    required this.spread,
    required this.top,
    this.onChanged,
  });

  final List<StudioApp> apps;
  final double frontWidth;

  /// Відстань від центру до сусіднього телефону.
  final double spread;
  final double top;

  /// Який застосунок вийшов наперед.
  final ValueChanged<StudioApp>? onChanged;

  @override
  State<PhoneCarousel> createState() => _PhoneCarouselState();
}

class _PhoneCarouselState extends State<PhoneCarousel> with SingleTickerProviderStateMixin {
  /// Позиція без меж: 0 — перший застосунок, 1 — другий, -1 — останній.
  late final _position = AnimationController.unbounded(vsync: this);
  int _target = 0;
  DateTime _lastWheel = DateTime(0);

  /// Нахил за курсором: від -1 до 1 по кожній осі.
  Offset _tilt = Offset.zero;

  /// Далі цієї відстані від центру телефон повністю прозорий.
  static const _visible = 1.6;

  int get _count => widget.apps.length;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final app in widget.apps) {
      precacheImage(AssetImage(app.shots.first.of(context.lang)), context, onError: (_, _) {});
    }
  }

  @override
  void dispose() {
    _position.dispose();
    super.dispose();
  }

  void _goTo(int target) {
    setState(() => _target = target);
    widget.onChanged?.call(widget.apps[target % _count]);
    if (MediaQuery.disableAnimationsOf(context)) {
      _position.value = target.toDouble();
    } else {
      _position.animateTo(
        target.toDouble(),
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _onDragUpdate(DragUpdateDetails details) =>
      _position.value -= details.delta.dx / widget.spread;

  void _onDragEnd(DragEndDetails details) {
    // Короткий різкий свайп теж перегортає, але не більш ніж на один телефон.
    final flick = details.velocity.pixelsPerSecond.dx / widget.spread * 0.2;
    _goTo((_position.value - flick).round().clamp(_target - 1, _target + 1));
  }

  /// Горизонтальний жест тачпада: один жест — один телефон.
  void _onSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    final delta = event.scrollDelta;
    if (delta.dx.abs() <= delta.dy.abs() || delta.dx.abs() < 4) return;
    GestureBinding.instance.pointerSignalResolver.register(event, (_) {
      final now = DateTime.now();
      final sameGesture = now.difference(_lastWheel) < const Duration(milliseconds: 180);
      _lastWheel = now;
      if (!sameGesture) _goTo(_target + (delta.dx > 0 ? 1 : -1));
    });
  }

  /// Зсув телефону від центру: від -count/2 до count/2.
  double _offsetOf(int index) {
    final raw = (index - _position.value) % _count;
    return raw > _count / 2 ? raw - _count : raw;
  }

  Widget _phone(int index, double offset, double center, Offset tilt) {
    final distance = offset.abs();
    final near = distance.clamp(0.0, 1.0);
    final far = (distance - 1).clamp(0.0, 1.0);
    final width = widget.frontWidth * (1 - 0.16 * near - 0.12 * far);
    final dx = offset.sign * widget.spread * (near + far * 0.25);
    final app = widget.apps[index];

    // Сусідні телефони розвернуті до центру, усі разом нахиляються за курсором.
    final turn = -offset.sign * (0.5 * near + 0.15 * far) + tilt.dx * 0.2;
    Widget phone = _Phone3D(
      width: width,
      turnX: -tilt.dy * 0.12,
      turnY: turn,
      child: PhoneFrame(app: app, width: width),
    );
    if (far > 0) phone = Opacity(opacity: 1 - far / (_visible - 1), child: phone);

    return Positioned(
      key: ValueKey(app.name),
      left: center - width / 2 + dx,
      top: widget.top + widget.frontWidth * 0.34 * near,
      child: ExcludeSemantics(
        excluding: distance > 0.5,
        child: GestureDetector(
          excludeFromSemantics: true,
          onTap: () => distance > 0.5
              ? _goTo((_position.value + offset).round())
              : showAppDetails(context, app),
          child: phone,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    return LayoutBuilder(
      builder: (context, box) => Listener(
        onPointerSignal: _onSignal,
        child: MouseRegion(
          cursor: SystemMouseCursors.grab,
          onHover: (e) {
            if (MediaQuery.disableAnimationsOf(context)) return;
            final p = e.localPosition;
            setState(() {
              _tilt = Offset(p.dx / box.maxWidth * 2 - 1, p.dy / box.maxHeight * 2 - 1);
            });
          },
          onExit: (_) => setState(() => _tilt = Offset.zero),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            excludeFromSemantics: true,
            onHorizontalDragStart: (_) => _position.stop(),
            onHorizontalDragUpdate: _onDragUpdate,
            onHorizontalDragEnd: _onDragEnd,
            onHorizontalDragCancel: () => _goTo(_target),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: TweenAnimationBuilder(
                    tween: Tween<Offset>(end: _tilt),
                    duration: const Duration(milliseconds: 260),
                    curve: Curves.easeOut,
                    builder: (context, tilt, _) => AnimatedBuilder(
                      animation: _position,
                      builder: (context, _) {
                        final phones = [
                          for (var i = 0; i < _count; i++)
                            if (_offsetOf(i) case final offset when offset.abs() < _visible)
                              (index: i, offset: offset),
                        ]..sort((a, b) => b.offset.abs().compareTo(a.offset.abs()));
                        return Stack(
                          clipBehavior: Clip.none,
                          children: [
                            for (final p in phones)
                              _phone(p.index, p.offset, box.maxWidth / 2, tilt),
                          ],
                        );
                      },
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 20,
                  child: Center(
                    child: _Controls(
                      app: widget.apps[_target % _count],
                      previousLabel: s.appPrevious,
                      nextLabel: s.appNext,
                      onPrevious: () => _goTo(_target - 1),
                      onNext: () => _goTo(_target + 1),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Телефон у просторі: перспектива, поворот і товщина корпусу.
class _Phone3D extends StatelessWidget {
  const _Phone3D({
    required this.width,
    required this.turnX,
    required this.turnY,
    required this.child,
  });

  final double width;
  final double turnX;
  final double turnY;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final depth = width * 0.075;
    const layers = 7;
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.32 / width)
        ..rotateX(turnX)
        ..rotateY(turnY),
      child: Stack(
        children: [
          // Шари корпусу позаду екрана: під кутом вони складаються в бічну грань.
          for (var i = layers; i > 0; i--)
            Positioned.fill(
              child: Transform(
                transform: Matrix4.translationValues(0, 0, depth * i / layers),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: i == layers ? const Color(0xFF1B2726) : const Color(0xFF566866),
                    borderRadius: BorderRadius.circular(width * 0.15),
                  ),
                ),
              ),
            ),
          child,
        ],
      ),
    );
  }
}

/// Назва застосунку спереду та кнопки гортання.
class _Controls extends StatelessWidget {
  const _Controls({
    required this.app,
    required this.previousLabel,
    required this.nextLabel,
    required this.onPrevious,
    required this.onNext,
  });

  final StudioApp app;
  final String previousLabel;
  final String nextLabel;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final style = IconButton.styleFrom(
      foregroundColor: AppColors.text,
      minimumSize: const Size.square(48),
    ).copyWith(side: AppTheme.focusSide(AppColors.neon));

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.onTiffany,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              style: style,
              tooltip: previousLabel,
              onPressed: onPrevious,
              icon: const Icon(Icons.chevron_left_rounded),
            ),
            SizedBox(
              // Стала ширина, щоб кнопки не стрибали під пальцем.
              width: 132,
              child: Tooltip(
                message: X.details.of(context.lang).replaceAll('{app}', app.name),
                excludeFromSemantics: true,
                child: TextButton(
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 16),
                  ).copyWith(side: AppTheme.focusSide(AppColors.neon)),
                  onPressed: () => showAppDetails(context, app),
                  child: Semantics(
                    liveRegion: true,
                    child: Text(app.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                ),
              ),
            ),
            IconButton(
              style: style,
              tooltip: nextLabel,
              onPressed: onNext,
              icon: const Icon(Icons.chevron_right_rounded),
            ),
          ],
        ),
      ),
    );
  }
}
