// Запуск: flutter test --platform chrome
@TestOn('browser')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:miron_studio/app.dart';
import 'package:miron_studio/core/l10n/app_lang.dart';

/// Сторінка не має «overflowed by N pixels» на жодній ширині та мові.
void main() {
  for (final width in [320.0, 375.0, 719.0, 720.0, 1079.0, 1080.0, 1440.0, 1920.0]) {
    testWidgets('без переповнень на ширині $width', (tester) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = Size(width, 900);
      // Тестовий шрифт має квадратні літери, помітно ширші за Manrope та Unbounded.
      tester.platformDispatcher.textScaleFactorTestValue = 0.75;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await tester.pumpWidget(const MironStudioApp());
      await tester.pump();
      expect(tester.takeException(), isNull);

      final toggle = find.byWidgetPredicate(
        (w) => w is Text && AppLang.values.any((l) => l.label == w.data),
      );
      await tester.tap(toggle);
      await tester.pump(const Duration(milliseconds: 400));
      expect(tester.takeException(), isNull);
    });
  }
}
