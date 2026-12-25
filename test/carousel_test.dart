// Запуск: flutter test --platform chrome
@TestOn('browser')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:miron_studio/app.dart';
import 'package:miron_studio/data/studio_apps.dart';
import 'package:miron_studio/presentation/widgets/phone_carousel.dart';

/// Карусель на першому екрані гортається кнопками та свайпом і йде по колу.
void main() {
  Finder shown(int index) => find.descendant(
    of: find.byType(PhoneCarousel),
    matching: find.text(studioApps[index % studioApps.length].name),
  );

  Finder arrow(IconData icon) =>
      find.descendant(of: find.byType(PhoneCarousel), matching: find.byIcon(icon));

  Future<void> open(WidgetTester tester) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(1440, 900);
    tester.platformDispatcher.textScaleFactorTestValue = 0.75;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(const MironStudioApp());
    await tester.pump();
    expect(shown(0), findsOneWidget);
  }

  Future<void> settle(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  testWidgets('кнопки гортають в обидва боки по колу', (tester) async {
    await open(tester);
    await tester.tap(arrow(Icons.chevron_left_rounded));
    await settle(tester);
    expect(shown(-1), findsOneWidget);

    for (var i = 0; i < 2; i++) {
      await tester.tap(arrow(Icons.chevron_right_rounded));
      await settle(tester);
    }
    expect(shown(1), findsOneWidget);
  });

  testWidgets('свайп ліворуч і праворуч', (tester) async {
    await open(tester);
    await tester.drag(find.byType(PhoneCarousel), const Offset(-200, 0));
    await settle(tester);
    expect(shown(1), findsOneWidget);

    await tester.drag(find.byType(PhoneCarousel), const Offset(200, 0));
    await settle(tester);
    expect(shown(0), findsOneWidget);
  });
}
