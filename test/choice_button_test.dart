import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mirpixel/presentation/widgets/choice_button.dart';

void main() {
  testWidgets('скрінрідер бачить назву, стан і дію разом', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: ChoiceButton(label: 'Android', selected: true, onTap: () => taps++),
        ),
      ),
    );
    expect(
      tester.getSemantics(find.byType(ChoiceButton)),
      isSemantics(label: 'Android', isToggled: true, hasTapAction: true),
    );
    await tester.tap(find.byType(ChoiceButton));
    expect(taps, 1);
  });
}
