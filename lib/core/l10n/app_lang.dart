import 'package:material_ui/material_ui.dart';

import 'strings.dart';

export 'strings.dart';

enum AppLang {
  uk('UA'),
  en('EN');

  const AppLang(this.label);
  final String label;
}

/// Текст для двох мов — використовується в даних про застосунки.
class LText {
  const LText({required this.uk, required this.en});
  final String uk;
  final String en;

  String of(AppLang lang) => switch (lang) {
        AppLang.uk => uk,
        AppLang.en => en,
      };
}

/// Перемикач мови без зайвих пакетів: ValueNotifier + InheritedNotifier.
class LangScope extends InheritedNotifier<ValueNotifier<AppLang>> {
  const LangScope({
    super.key,
    required ValueNotifier<AppLang> super.notifier,
    required super.child,
  });

  static ValueNotifier<AppLang> _notifier(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LangScope>();
    assert(scope != null, 'LangScope not found in context');
    return scope!.notifier!;
  }

  static AppLang of(BuildContext context) => _notifier(context).value;

  static void select(BuildContext context, AppLang lang) =>
      _notifier(context).value = lang;
}

extension LangContext on BuildContext {
  AppLang get lang => LangScope.of(this);
  S get s => S.of(lang);
}
