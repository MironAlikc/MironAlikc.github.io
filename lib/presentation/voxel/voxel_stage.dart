import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import 'voxel_shapes.dart';

/// Об'ємна сцена з кубиків: крутиться мишею чи пальцем, реагує на курсор,
/// а при зміні [shape] розсипається й збирається в нову фігуру.
class VoxelStage extends StatefulWidget {
  const VoxelStage({super.key, required this.shape, required this.onTap});

  final VoxelShape shape;
  final VoidCallback onTap;

  @override
  State<VoxelStage> createState() => _VoxelStageState();
}

class _VoxelStageState extends State<VoxelStage> with SingleTickerProviderStateMixin {
  late final _scene = VoxelScene(widget.shape);
  late final Ticker _ticker = createTicker(_tick);
  Duration _last = Duration.zero;
  ScrollPosition? _position;
  bool _still = false;
  bool _dragging = false;
  bool _introduced = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = MediaQuery.disableAnimationsOf(context);
    _position?.removeListener(_check);
    _position = Scrollable.maybeOf(context)?.position?..addListener(_check);
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  @override
  void didUpdateWidget(VoxelStage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.shape != oldWidget.shape) _scene.morphTo(widget.shape, instant: _still);
  }

  /// Рахуємо кадри лише тоді, коли сцену видно на екрані.
  void _check() {
    if (!mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final visible = top < MediaQuery.sizeOf(context).height && top + box.size.height > 0;
    if (visible && !_still && !_ticker.isActive) {
      _last = Duration.zero;
      if (!_introduced) _scene.scatter();
      _introduced = true;
      _ticker.start();
    } else if ((!visible || _still) && _ticker.isActive) {
      _ticker.stop();
    }
  }

  void _tick(Duration now) {
    final dt = ((now - _last).inMicroseconds / 1e6).clamp(0.0, 0.05);
    _last = now;
    _scene.advance(dt, held: _dragging);
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    _ticker.dispose();
    _scene.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.grab,
      onHover: (e) => _scene.pointer = e.localPosition,
      onExit: (_) => _scene.pointer = null,
      child: GestureDetector(
        // Лише горизонтальний жест: сторінка на телефоні гортається як завжди.
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onTap: widget.onTap,
        onHorizontalDragStart: (_) => _dragging = true,
        onHorizontalDragUpdate: (d) => _scene.drag(d.delta.dx / (context.size!.width / 2)),
        onHorizontalDragEnd: (d) {
          _dragging = false;
          _scene.fling(d.velocity.pixelsPerSecond.dx / (context.size!.width / 2));
        },
        onHorizontalDragCancel: () => _dragging = false,
        child: RepaintBoundary(
          child: CustomPaint(size: Size.infinite, painter: VoxelPainter(_scene)),
        ),
      ),
    );
  }
}

/// Стан сцени: де зараз кожен кубик і як повернута фігура.
class VoxelScene extends ChangeNotifier {
  VoxelScene(this._shape) {
    final random = math.Random(3);
    for (var i = 0; i < count; i++) {
      final a = random.nextDouble() * math.pi * 2;
      final up = random.nextDouble() * 2 - 1;
      final flat = math.sqrt(1 - up * up);
      final reach = 4 + random.nextDouble() * 9;
      _burst[i * 3] = math.cos(a) * flat * reach;
      _burst[i * 3 + 1] = up * reach;
      _burst[i * 3 + 2] = math.sin(a) * flat * reach;
      _delay[i] = random.nextDouble() * 0.35;
    }
    _load(_shape, _to, _toColor);
    _settle();
  }

  static final int count = VoxelShapes.maxCount;

  /// Тривалість перетворення, секунди.
  static const _duration = 1.5;
  static const _planetSpeed = 0.14;

  VoxelShape _shape;

  /// x, y, z і розмір кожного кубика.
  final now = Float32List(count * 4);
  final color = Float32List(count * 3);
  final _from = Float32List(count * 4);
  final _fromColor = Float32List(count * 3);
  final _to = Float32List(count * 4);
  final _toColor = Float32List(count * 3);
  final _burst = Float32List(count * 3);
  final _delay = Float32List(count);

  double _progress = 1;
  double _time = 0;
  double _speed = _planetSpeed;

  /// Починаємо з Європи, трохи повернутої праворуч.
  double yaw = -0.95;
  double pitch = 0.42;
  Offset? pointer;

  bool get _flat => _shape != VoxelShape.planet;
  bool get isPlanetReady => !_flat && _progress == 1;

  static void _load(VoxelShape shape, Float32List place, Float32List color) {
    final voxels = VoxelShapes.all[shape]!;
    for (var i = 0; i < count; i++) {
      // Зайві кубики ховаються всередині інших.
      final v = voxels[i % voxels.length];
      place
        ..[i * 4] = v.x
        ..[i * 4 + 1] = v.y
        ..[i * 4 + 2] = v.z
        ..[i * 4 + 3] = i < voxels.length ? v.scale : 0;
      color
        ..[i * 3] = (v.color >> 16 & 255).toDouble()
        ..[i * 3 + 1] = (v.color >> 8 & 255).toDouble()
        ..[i * 3 + 2] = (v.color & 255).toDouble();
    }
  }

  void _settle() {
    now.setAll(0, _to);
    color.setAll(0, _toColor);
    _progress = 1;
  }

  /// Розкидає кубики, щоб фігура зібралася на очах.
  void scatter() {
    for (var i = 0; i < count; i++) {
      for (var k = 0; k < 3; k++) {
        _from[i * 4 + k] = _burst[i * 3 + k] * 2;
      }
      _from[i * 4 + 3] = 0;
    }
    _fromColor.setAll(0, _toColor);
    now.setAll(0, _from);
    _progress = 0;
  }

  void morphTo(VoxelShape shape, {bool instant = false}) {
    _shape = shape;
    _from.setAll(0, now);
    _fromColor.setAll(0, color);
    _load(shape, _to, _toColor);
    _progress = 0;
    // Найкоротший шлях до положення обличчям до глядача.
    yaw = (yaw + math.pi) % (2 * math.pi) - math.pi;
    if (instant) {
      yaw = _flat ? -0.45 : -0.75;
      pitch = _flat ? 0.16 : 0.42;
      _settle();
    }
    notifyListeners();
  }

  void drag(double radians) {
    yaw += radians;
    notifyListeners();
  }

  void fling(double radiansPerSecond) => _speed = radiansPerSecond.clamp(-7.0, 7.0);

  void advance(double dt, {bool held = false}) {
    _time += dt;
    if (!held) {
      if (_flat) {
        // Пласкі фігури гойдаються, щоб завжди було видно лицьовий бік.
        final target = -0.5 * math.cos(_time * 0.8);
        _speed += ((target - yaw) * 9 - _speed * 4.5) * dt;
      } else {
        _speed += (_planetSpeed - _speed) * math.min(1, dt * 1.4);
      }
      yaw += _speed * dt;
    }
    pitch += ((_flat ? 0.16 : 0.42) - pitch) * math.min(1, dt * 3);

    if (_progress < 1) {
      _progress = math.min(1, _progress + dt / _duration);
      if (_progress == 1) {
        _settle();
      } else {
        for (var i = 0; i < count; i++) {
          final t = ((_progress - _delay[i]) / 0.65).clamp(0.0, 1.0);
          final e = t * t * (3 - 2 * t);
          final out = math.sin(math.pi * e);
          for (var k = 0; k < 4; k++) {
            final j = i * 4 + k;
            now[j] =
                _from[j] + (_to[j] - _from[j]) * e + (k < 3 ? _burst[i * 3 + k] * out * 0.55 : 0);
          }
          for (var j = i * 3; j < i * 3 + 3; j++) {
            color[j] = _fromColor[j] + (_toColor[j] - _fromColor[j]) * e;
          }
        }
      }
    }
    // Живий піксель пульсує.
    if (_progress == 1) now[3] = _to[3] * (1 + 0.14 * math.sin(_time * 3));
    notifyListeners();
  }
}

class VoxelPainter extends CustomPainter {
  VoxelPainter(this.scene) : super(repaint: scene);

  final VoxelScene scene;

  /// Відстань камери та півширина сцени в кубиках.
  static const _camera = 46.0;
  static const _half = 12.2;

  static final _n = VoxelScene.count;
  final _seen = Float64List(_n * 3);
  final _order = List<int>.generate(_n, (i) => i);
  final _points = Float32List(_n * 3 * 8);
  final _colors = Int32List(_n * 3 * 4);
  final _indices = Uint16List(_n * 3 * 6);

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2, cy = size.height / 2;
    final unit = size.shortestSide / 2 / _half;
    final cosY = math.cos(scene.yaw), sinY = math.sin(scene.yaw);
    final cosP = math.cos(scene.pitch), sinP = math.sin(scene.pitch);
    final place = scene.now, tint = scene.color;
    final pointer = scene.pointer;

    for (var i = 0; i < _n; i++) {
      final x = place[i * 4], y = place[i * 4 + 1], z = place[i * 4 + 2];
      final sx = x * cosY + z * sinY;
      final depth = -x * sinY + z * cosY;
      final sy = y * cosP + depth * sinP;
      var sz = -y * sinP + depth * cosP;
      if (pointer != null && sz > 0) {
        // Кубики під курсором тягнуться до глядача.
        final dx = (pointer.dx - cx) / unit - sx, dy = (pointer.dy - cy) / unit - sy;
        final near = 1 - math.sqrt(dx * dx + dy * dy) / 4.5;
        if (near > 0) sz += near * near * 5;
      }
      _seen
        ..[i * 3] = sx
        ..[i * 3 + 1] = sy
        ..[i * 3 + 2] = sz;
    }
    _order.sort((a, b) => _seen[a * 3 + 2].compareTo(_seen[b * 3 + 2]));

    // Осі кубика після повороту; усі кубики повернуті однаково.
    final axes = [
      [cosY, -sinY * sinP, -sinY * cosP],
      [0.0, cosP, -sinP],
      [sinY, cosY * sinP, cosY * cosP],
    ];

    final hideBack = scene.isPlanetReady;
    var faces = 0;
    for (final i in _order) {
      final half = place[i * 4 + 3] * 0.46;
      if (half < 0.02) continue;
      final x = _seen[i * 3], y = _seen[i * 3 + 1], z = _seen[i * 3 + 2];
      // Зворотний бік зібраної планети закритий переднім.
      if (hideBack && z < -2.5) continue;
      // Далекі кубики темніші: з'являється глибина.
      final fog = (0.88 + z * 0.026).clamp(0.4, 1.0);

      for (var a = 0; a < 3; a++) {
        final n = axes[a], u = axes[(a + 1) % 3], v = axes[(a + 2) % 3];
        // З двох протилежних граней видно щонайбільше одну.
        final facing = -n[0] * x - n[1] * y + n[2] * (_camera - z);
        if (facing.abs() <= half) continue;
        final s = facing > 0 ? 1.0 : -1.0;
        final light = -n[0] * s * 0.42 - n[1] * s * 0.72 + n[2] * s * 0.78;
        final shade = (0.7 + 0.42 * light).clamp(0.3, 1.0) * fog;
        final argb =
            0xFF000000 |
            (tint[i * 3] * shade).round().clamp(0, 255) << 16 |
            (tint[i * 3 + 1] * shade).round().clamp(0, 255) << 8 |
            (tint[i * 3 + 2] * shade).round().clamp(0, 255);

        for (var c = 0; c < 4; c++) {
          final p = c == 0 || c == 3 ? -half : half;
          final q = c < 2 ? -half : half;
          final px = x + n[0] * s * half + u[0] * p + v[0] * q;
          final py = y + n[1] * s * half + u[1] * p + v[1] * q;
          final pz = z + n[2] * s * half + u[2] * p + v[2] * q;
          final k = unit * _camera / (_camera - pz);
          _points
            ..[faces * 8 + c * 2] = cx + px * k
            ..[faces * 8 + c * 2 + 1] = cy + py * k;
          _colors[faces * 4 + c] = argb;
        }
        final first = faces * 4, at = faces * 6;
        _indices
          ..[at] = first
          ..[at + 1] = first + 1
          ..[at + 2] = first + 2
          ..[at + 3] = first
          ..[at + 4] = first + 2
          ..[at + 5] = first + 3;
        faces++;
      }
    }

    final vertices = ui.Vertices.raw(
      VertexMode.triangles,
      Float32List.sublistView(_points, 0, faces * 8),
      colors: Int32List.sublistView(_colors, 0, faces * 4),
      indices: Uint16List.sublistView(_indices, 0, faces * 6),
    );
    canvas.drawVertices(vertices, BlendMode.dst, Paint());
    vertices.dispose();
  }

  @override
  bool shouldRepaint(VoxelPainter oldDelegate) => oldDelegate.scene != scene;
}
