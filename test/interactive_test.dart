// Запуск: flutter test --platform chrome
@TestOn('browser')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:miron_studio/app.dart';
import 'package:miron_studio/core/l10n/app_lang.dart';
import 'package:miron_studio/core/l10n/extra_strings.dart';
import 'package:miron_studio/presentation/voxel/voxel_stage.dart';

/// Вікна, конструктор і розкривні блоки працюють і вміщаються на екрані.
void main() {
  Finder either(LText text) =>
      find.byWidgetPredicate((w) => w is Text && (w.data == text.uk || w.data == text.en));

  for (final size in const [Size(320, 640), Size(375, 812), Size(820, 1100), Size(1440, 900)]) {
    testWidgets('усе відкривається на $size', (tester) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = size;
      tester.platformDispatcher.textScaleFactorTestValue = 0.75;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpWidget(const MirPixelApp());
      await tester.pump();

      Future<void> settle() async {
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 600));
        expect(tester.takeException(), isNull);
      }

      Future<void> tap(Finder finder) async {
        // По центру, щоб ціль не сховалася під шапкою.
        Scrollable.ensureVisible(tester.element(finder), alignment: 0.5);
        await settle();
        await tester.tap(finder);
        await settle();
      }

      // Вікно застосунку з каруселі.
      await tap(find.text('Pocket Brain').first);
      expect(find.byIcon(Icons.close_rounded), findsOneWidget);
      await tap(find.byIcon(Icons.swipe_rounded));
      await tap(find.byIcon(Icons.close_rounded));
      expect(find.byIcon(Icons.close_rounded), findsNothing);

      // Гра.
      await tap(either(X.play));
      await tap(find.byIcon(Icons.keyboard_double_arrow_down_rounded));
      await tap(find.byIcon(Icons.pause_rounded));
      expect(either(X.gameResume), findsOneWidget);
      await tap(find.byIcon(Icons.close_rounded));

      // Демо.
      await tap(either(X.demoExamples[1]));
      expect(find.text('18:30'), findsOneWidget);

      // Послуги й питання.
      expect(either(X.serviceDetails[0][0]), findsNothing);
      await tap(find.byIcon(Icons.add_rounded).first);
      expect(either(X.serviceDetails[0][0]), findsOneWidget);
      await tap(either(X.faq[0].$1));
      expect(either(X.faq[0].$2), findsOneWidget);

      // Світ із пікселів: усі фігури, натискання на саму сцену.
      for (final shape in X.worldShapes.reversed) {
        await tap(either(shape).last);
      }
      await tap(find.byType(VoxelStage));

      // Конструктор: усі функції вміщаються на екрані телефону.
      for (final icon in const [
        Icons.credit_card_rounded,
        Icons.map_rounded,
        Icons.chat_bubble_rounded,
        Icons.photo_camera_rounded,
        Icons.notifications_rounded,
        Icons.bar_chart_rounded,
      ]) {
        await tap(find.byIcon(icon).first);
        expect(find.byIcon(icon), findsNWidgets(2));
      }
    });
  }
}
