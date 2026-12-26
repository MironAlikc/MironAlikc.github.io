// Запуск: flutter test --platform chrome
@TestOn('browser')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:miron_studio/presentation/voxel/voxel_shapes.dart';
import 'package:miron_studio/presentation/voxel/voxel_stage.dart';

void main() {
  test('суходіл і океан на своїх місцях', () {
    for (final (lat, lon) in [(50.0, 31.0), (40.0, -100.0), (-25.0, 135.0), (0.0, 25.0)]) {
      expect(VoxelShapes.isLand(lat, lon), isTrue, reason: '$lat, $lon');
    }
    for (final (lat, lon) in [(0.0, -150.0), (30.0, -45.0), (-30.0, 80.0)]) {
      expect(VoxelShapes.isLand(lat, lon), isFalse, reason: '$lat, $lon');
    }
  });

  test('індекси вершин вміщаються в 16 біт', () {
    expect(VoxelShapes.maxCount * 3 * 4, lessThan(65536));
  });

  test('кубики збираються в нову фігуру, навіть якщо перебити рух', () {
    final scene = VoxelScene(VoxelShape.planet);
    scene.morphTo(VoxelShape.logo);
    for (var i = 0; i < 20; i++) {
      scene.advance(0.05);
    }
    scene.morphTo(VoxelShape.phone);
    for (var i = 0; i < 40; i++) {
      scene.advance(0.05);
    }
    final phone = VoxelShapes.all[VoxelShape.phone]!;
    for (var i = 1; i < phone.length; i++) {
      expect(scene.now[i * 4], closeTo(phone[i].x, 0.001));
      expect(scene.now[i * 4 + 1], closeTo(phone[i].y, 0.001));
    }
    expect(scene.yaw.abs(), lessThan(3));
    scene.dispose();
  });
}
