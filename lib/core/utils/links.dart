import 'package:url_launcher/url_launcher.dart';
import 'package:web/web.dart' as web;

abstract final class Links {
  static const email = 'mirpixel.studio@gmail.com';
  static const github = 'https://github.com/MironAlikc';

  /// Встав сюди 'https://t.me/нік' — кнопка Telegram з'явиться
  /// в контактах і футері сама. null — кнопки немає.
  static const String? telegram = null;

  static Future<void> open(Uri uri) => launchUrl(uri, webOnlyWindowName: '_blank');

  static Future<void> openUrl(String url) => open(Uri.parse(url));

  /// Повна адреса сторінки з папки web/ (напр. `pocket-brain/privacy.html`)
  /// відносно base-href — працює і на `user.github.io/repo/`, і на своєму домені.
  static Uri page(String path) => Uri.parse(web.document.baseURI).resolve(path);

  static Future<void> mail({String? subject, String? body}) => launchUrl(
    Uri(
      scheme: 'mailto',
      path: email,
      // queryParameters кодує пробіли як «+», тому збираємо query вручну.
      query: _encode({'subject': ?subject, 'body': ?body}),
    ),
  );

  static String? _encode(Map<String, String> params) => params.isEmpty
      ? null
      : params.entries.map((e) => '${e.key}=${Uri.encodeComponent(e.value)}').join('&');
}
