import 'package:web/web.dart' as web;

/// Мова сторінки в браузері: атрибут `<html lang>` і збережений вибір.
abstract final class PageLang {
  static const _key = 'miron_studio_lang';

  /// `?lang=en` у посиланні важливіший за збережений вибір —
  /// так можна надіслати клієнту одразу англійську версію.
  static String? get requested => Uri.base.queryParameters['lang'] ?? _read();

  static void apply(String code) => web.document.documentElement?.setAttribute('lang', code);

  static void save(String code) {
    // У приватному режимі сховище може бути недоступне — це не помилка.
    try {
      web.window.localStorage.setItem(_key, code);
    } catch (_) {}
    _updateAddress(code);
  }

  /// Якщо в адресі є `?lang=`, оновлюємо його: інакше після перезавантаження
  /// повернулася б мова з посилання, а не обрана.
  static void _updateAddress(String code) {
    final uri = Uri.base;
    if (!uri.queryParameters.containsKey('lang')) return;
    final next = uri.replace(queryParameters: {...uri.queryParameters, 'lang': code});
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
