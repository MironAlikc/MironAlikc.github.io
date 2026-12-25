import 'package:material_ui/material_ui.dart';

import 'core/l10n/app_lang.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/keyboard_nav.dart';
import 'core/utils/page_lang.dart';
import 'presentation/home_page.dart';

class MironStudioApp extends StatefulWidget {
  const MironStudioApp({super.key});

  @override
  State<MironStudioApp> createState() => _MironStudioAppState();
}

class _MironStudioAppState extends State<MironStudioApp> {
  late final ValueNotifier<AppLang> _lang = ValueNotifier(_initialLang());

  @override
  void initState() {
    super.initState();
    KeyboardNav.attach();
    _lang.addListener(_onLangChanged);
    // Після першого кадру: Flutter сам ставить lang="en-US" під час старту.
    WidgetsBinding.instance.addPostFrameCallback((_) => PageLang.apply(_lang.value.name));
  }

  void _onLangChanged() {
    PageLang.save(_lang.value.name);
    setState(() {});
    WidgetsBinding.instance.addPostFrameCallback((_) => PageLang.apply(_lang.value.name));
  }

  /// Посилання або збережений вибір → мова браузера (uk/ru — українська, решта — англійська).
  static AppLang _initialLang() {
    final requested = AppLang.values.asNameMap()[PageLang.requested];
    if (requested != null) return requested;
    final code = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
    return const {'uk', 'ru'}.contains(code) ? AppLang.uk : AppLang.en;
  }

  @override
  void dispose() {
    KeyboardNav.detach();
    _lang.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LangScope(
      notifier: _lang,
      child: MaterialApp(
        title: S.of(_lang.value).pageTitle,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        home: const HomePage(),
      ),
    );
  }
}
