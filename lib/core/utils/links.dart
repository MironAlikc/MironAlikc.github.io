import 'package:url_launcher/url_launcher.dart';

abstract final class Links {
  static const email = 'mironyuk.apps@gmail.com';
  static const github = 'https://github.com/MironAlikc';

  static Future<void> open(Uri uri) =>
      launchUrl(uri, webOnlyWindowName: '_blank');

  static Future<void> openUrl(String url) => open(Uri.parse(url));

  /// Відкриває сторінку з папки web/ (напр. `pocket-brain/privacy.html`)
  /// відносно base-href — працює і на `user.github.io/repo/`, і на своєму домені.
  static Future<void> openSitePage(String path) => open(Uri.base.resolve(path));

  static Future<void> mail({String? subject, String? body}) => launchUrl(
        Uri(
          scheme: 'mailto',
          path: email,
          // queryParameters кодує пробіли як «+», тому збираємо query вручну.
          query: _encode({
            if (subject != null) 'subject': subject,
            if (body != null) 'body': body,
          }),
        ),
      );

  static String? _encode(Map<String, String> params) => params.isEmpty
      ? null
      : params.entries
          .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
          .join('&');
}
