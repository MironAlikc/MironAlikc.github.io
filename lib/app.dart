import 'package:material_ui/material_ui.dart';

import 'core/l10n/app_lang.dart';
import 'core/theme/app_theme.dart';
import 'presentation/home_page.dart';

class MironStudioApp extends StatefulWidget {
  const MironStudioApp({super.key});

  @override
  State<MironStudioApp> createState() => _MironStudioAppState();
}

class _MironStudioAppState extends State<MironStudioApp> {
  late final ValueNotifier<AppLang> _lang = ValueNotifier(_initialLang());

  /// Українська за замовчуванням, англійська — якщо мова браузера не uk/ru.
  static AppLang _initialLang() {
    final code = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
    return const {'uk', 'ru'}.contains(code) ? AppLang.uk : AppLang.en;
  }

  @override
  void dispose() {
    _lang.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LangScope(
      notifier: _lang,
      child: MaterialApp(
        title: 'Miron Studio',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        home: const HomePage(),
      ),
    );
  }
}
