import 'package:material_ui/material_ui.dart';

/// Фірмова палітра Miron Studio: темний бірюзовий фон + неоновий Tiffany.
abstract final class AppColors {
  // Акценти
  static const tiffany = Color(0xFF0ABAB5);
  static const neon = Color(0xFF5FE3DE);
  static const onTiffany = Color(0xFF0E2A2A);

  // Темний фон сторінки
  static const bg = Color(0xFF0B1F1E);
  static const bgDeep = Color(0xFF071514);
  static const panel = Color(0xFF102927);
  static const line = Color(0x330ABAB5);
  static const text = Color(0xFFE6F7F6);
  static const textMuted = Color(0xFF8FB3B0);

  // Картки застосунків — темна бірюзова «скляна» панель
  static const card = Color(0xFF12302E);
  static const cardInk = text;
  static const cardMuted = textMuted;
  static const cardBorder = Color(0x400ABAB5);
  static const cardTag = Color(0x1F0ABAB5);
  static const cardAccent = tiffany;

  // Статус «Тестування» — приглушений бурштин
  static const testingBg = Color(0x26F2B925);
  static const testingText = Color(0xFFF2C94C);
}
