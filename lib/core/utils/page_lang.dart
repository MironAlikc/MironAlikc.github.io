import 'package:web/web.dart' as web;

/// Мова сторінки в браузері: атрибут `<html lang>` і збережений вибір.
abstract final class PageLang {
  /// Стара назва навмисно: під цим ключем уже збережено мову відвідувачів.
  static const _key = 'miron_studio_lang';

  /// Мова з адреси (`?lang=en` або `/en/`) важливіша за збережений вибір —
  /// так можна надіслати клієнту одразу англійську версію.
  /// Невідому мову пропускаємо.
  static String? get requested => [
    Uri.base.queryParameters['lang'],
    if (_onEnglishPage) 'en',
    _read(),
  ].where(const {'uk', 'en'}.contains).firstOrNull;

  /// Сторінка web/en/index.html: той самий сайт з англійським описом для пошуку.
  static bool get _onEnglishPage => Uri.base.path.contains(RegExp(r'/en/(index\.html)?$'));

  static void apply(String code) => web.document.documentElement?.setAttribute('lang', code);

  static void save(String code) {
    // У приватному режимі сховище може бути недоступне — це не помилка.
    try {
      web.window.localStorage.setItem(_key, code);
    } catch (_) {}
    _updateAddress(code);
  }

  /// Якщо мова записана в адресі, оновлюємо її: інакше після перезавантаження
  /// повернулася б мова з посилання, а не обрана.
  static void _updateAddress(String code) {
    var next = Uri.base;
    if (_onEnglishPage && code != 'en') {
      next = next.replace(path: Uri.parse(web.document.baseURI).path);
    }
    if (next.queryParameters.containsKey('lang')) {
      next = next.replace(queryParameters: {...next.queryParameters, 'lang': code});
    }
    if (next == Uri.base) return;
    web.window.history.replaceState(web.window.history.state, '', next.toString());
  }

  static String? _read() {
    try {
      return web.window.localStorage.getItem(_key);
    } catch (_) {
      return null;
    }
  }
}
