import 'dart:js_interop';

import 'package:flutter/services.dart';
import 'package:web/web.dart' as web;

/// Копіює текст і повертає, чи вдалося. Вбудовані браузери месенджерів часто
/// забороняють новий Clipboard API, тому є запасний спосіб через приховане поле.
Future<bool> copyText(String text) async {
  try {
    await Clipboard.setData(ClipboardData(text: text));
    return true;
  } catch (_) {
    return _copyWithField(text);
  }
}

bool _copyWithField(String text) {
  final previous = web.document.activeElement;
  final field = web.HTMLTextAreaElement()
    ..value = text
    ..readOnly = true;
  field.style
    ..position = 'fixed'
    ..opacity = '0';
  web.document.body?.append(field);
  try {
    field.select();
    return web.document.execCommand('copy');
  } catch (_) {
    return false;
  } finally {
    field.remove();
    if (previous.isA<web.HTMLElement>()) (previous as web.HTMLElement).focus();
  }
}
