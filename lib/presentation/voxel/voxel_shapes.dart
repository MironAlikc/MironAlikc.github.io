import 'dart:math' as math;

/// Один кубик фігури: місце, колір і розмір (1 = звичайний).
class Voxel {
  const Voxel(this.x, this.y, this.z, this.color, [this.scale = 1]);

  final double x, y, z;
  final int color;
  final double scale;
}

enum VoxelShape { planet, logo, phone }

/// Фігури з кубиків. Вісь X праворуч, Y вниз, Z до глядача.
/// Перший кубик кожної фігури — «живий» білий піксель із логотипа.
abstract final class VoxelShapes {
  static const _white = 0xFFFFFF;
  static const _sea = 0x17605C;
  static const _land = 0x5FE3DE;

  static final Map<VoxelShape, List<Voxel>> all = {
    VoxelShape.planet: _planet(),
    VoxelShape.logo: _logo(),
    VoxelShape.phone: _phone(),
  };

  static final int maxCount = all.values.map((s) => s.length).reduce(math.max);

  /// Живий піксель лишається першим, решта перемішана: так кубики розлітаються роєм.
  static List<Voxel> _arrange(Voxel lit, List<Voxel> rest) => [
    lit,
    ...rest..shuffle(math.Random(7)),
  ];

  // Суходіл із кроком 10°: рядки від північного полюса, стовпці від 180° зх. д.
  static const List<List<(int, int)>> _landRows = [
    [(12, 15)],
    [(6, 11), (12, 16), (19, 19), (27, 29)],
    [(1, 10), (12, 13), (16, 16), (18, 35)],
    [(5, 11), (17, 17), (18, 31), (33, 33)],
    [(5, 11), (17, 21), (22, 30), (32, 32)],
    [(5, 10), (17, 18), (21, 30), (31, 31)],
    [(6, 8), (16, 23), (25, 29)],
    [(8, 9), (16, 22), (25, 25), (27, 28), (30, 30)],
    [(10, 12), (17, 22), (28, 29)],
    [(10, 14), (19, 21), (28, 32)],
    [(10, 14), (19, 22), (30, 32)],
    [(11, 13), (19, 22), (29, 33)],
    [(11, 12), (19, 20), (29, 29), (31, 32), (35, 35)],
    [(11, 11), (35, 35)],
    [(11, 11)],
    [(11, 11), (18, 33)],
    [(0, 35)],
    [(0, 35)],
  ];

  /// Чи є суходіл у точці; градуси, південь і захід від'ємні.
  static bool isLand(double lat, double lon) {
    final row = ((90 - lat) / 10).floor().clamp(0, 17);
    final col = ((lon + 180) / 10).floor().clamp(0, 35);
    return _landRows[row].any((r) => col >= r.$1 && col <= r.$2);
  }

  static List<Voxel> _planet() {
    const radius = 13;
    // Кубики дрібніші, а планета того самого розміру.
    const unit = 9.4 / radius;
    // Київ: 50° пн. ш., 31° сх. д.
    const lat = 50 * math.pi / 180, lon = 31 * math.pi / 180;
    final home = (math.cos(lat) * math.sin(lon), -math.sin(lat), math.cos(lat) * math.cos(lon));

    final cells = <Voxel>[];
    for (var x = -radius; x <= radius; x++) {
      for (var y = -radius; y <= radius; y++) {
        for (var z = -radius; z <= radius; z++) {
          final r = math.sqrt(x * x + y * y + z * z);
          if (r < radius - 0.6 || r >= radius + 0.4) continue;
          final land = isLand(
            math.asin(-y / r) * 180 / math.pi,
            math.atan2(x.toDouble(), z.toDouble()) * 180 / math.pi,
          );
          // Суходіл трохи вищий за море.
          final lift = (land ? 1.05 : 1.0) * unit;
          cells.add(Voxel(x * lift, y * lift, z * lift, land ? _land : _sea, unit));
        }
      }
    }
    return _arrange(Voxel(home.$1 * 10.6, home.$2 * 10.6, home.$3 * 10.6, _white, 1.2), cells);
  }

  static List<Voxel> _logo() {
    const rows = ['X...o', 'XX.XX', 'X.X.X', 'X...X', 'X...X'];
    const unit = 1.25;
    final cells = <Voxel>[];
    Voxel? lit;
    for (var cy = 0; cy < 5; cy++) {
      for (var cx = 0; cx < 5; cx++) {
        final mark = rows[cy][cx];
        if (mark == '.') continue;
        for (var i = 0; i < 45; i++) {
          final x = cx * 3 + i % 3 - 7;
          final y = cy * 3 + i ~/ 3 % 3 - 7;
          final z = i ~/ 9 - 2;
          final voxel = Voxel(x * unit, y * unit, z * unit, mark == 'o' ? _white : 0x0ABAB5, unit);
          if (mark == 'o' && lit == null) {
            lit = voxel;
          } else {
            cells.add(voxel);
          }
        }
      }
    }
    return _arrange(lit!, cells);
  }

  static List<Voxel> _phone() {
    const body = 0x5C7472, screen = 0xEAF6F5, ink = 0x12302E;
    const tiles = [0x0ABAB5, 0xCDE84A, 0x0C6B61, 0xFFC91F, 0x5FE3DE, 0x12302E];
    final cells = <Voxel>[];
    for (var x = -5; x <= 5; x++) {
      for (var y = -10; y <= 10; y++) {
        if (x.abs() == 5 && y.abs() == 10) continue;
        for (var z = -1; z <= 1; z++) {
          var color = body;
          if (z == 1 && x.abs() < 5 && y.abs() < 10) {
            color = screen;
            final tileColumn = x.abs() >= 1 && x.abs() <= 3;
            final row = (y + 5) ~/ 4;
            if (tileColumn && y >= -5 && y <= 5 && (y + 5) % 4 != 3) {
              color = tiles[row * 2 + (x > 0 ? 1 : 0)];
            } else if (x.abs() <= 1 && (y == -9 || y == 8)) {
              color = ink;
            }
          }
          cells.add(Voxel(x.toDouble(), y.toDouble(), z.toDouble(), color));
        }
      }
    }
    // Сповіщення на кутку першої плитки.
    return _arrange(const Voxel(-1, -5, 2.2, _white, 1.1), cells);
  }
}
