import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  /// Широкий шрифт заголовків із кирилицею.
  static const headingFont = 'Unbounded';
  static const bodyFont = 'Manrope';

  /// Стиль заголовка з потрібною товщиною — google_fonts завантажує саме цей файл шрифту.
  static TextStyle heading({
    required double size,
    FontWeight weight = FontWeight.w700,
    Color color = AppColors.neon,
    double? height,
    double? letterSpacing,
  }) => GoogleFonts.getFont(
    headingFont,
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );

  /// Накладає шрифт на всі стилі теми.
  /// GoogleFonts.xxxTextTheme() не підходить: він працює зі старим TextTheme
  /// з flutter/material, а не з material_ui. getFont() працює з TextStyle — він спільний.
  static TextTheme _withFont(TextTheme t, String family) {
    TextStyle? f(TextStyle? s) => GoogleFonts.getFont(family, textStyle: s);
    return t.copyWith(
      displayLarge: f(t.displayLarge),
      displayMedium: f(t.displayMedium),
      displaySmall: f(t.displaySmall),
      headlineLarge: f(t.headlineLarge),
      headlineMedium: f(t.headlineMedium),
      headlineSmall: f(t.headlineSmall),
      titleLarge: f(t.titleLarge),
      titleMedium: f(t.titleMedium),
      titleSmall: f(t.titleSmall),
      bodyLarge: f(t.bodyLarge),
      bodyMedium: f(t.bodyMedium),
      bodySmall: f(t.bodySmall),
      labelLarge: f(t.labelLarge),
      labelMedium: f(t.labelMedium),
      labelSmall: f(t.labelSmall),
    );
  }

  static ThemeData get dark {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.tiffany,
        brightness: Brightness.dark,
        primary: AppColors.tiffany,
        onPrimary: AppColors.onTiffany,
        surface: AppColors.panel,
        onSurface: AppColors.text,
      ),
      scaffoldBackgroundColor: AppColors.bg,
    );

    final body = _withFont(
      base.textTheme,
      bodyFont,
    ).apply(bodyColor: AppColors.text, displayColor: AppColors.text);

    TextStyle? h(TextStyle? style) =>
        GoogleFonts.getFont(headingFont, textStyle: style);

    final text = body.copyWith(
      displayLarge: h(body.displayLarge),
      displayMedium: h(body.displayMedium),
      displaySmall: h(body.displaySmall),
      headlineLarge: h(body.headlineLarge),
      headlineMedium: h(body.headlineMedium),
      headlineSmall: h(body.headlineSmall),
    );

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    );
    const padding = EdgeInsets.symmetric(horizontal: 26, vertical: 20);
    final label = text.labelLarge?.copyWith(
      fontWeight: FontWeight.w700,
      letterSpacing: 0.3,
    );

    return base.copyWith(
      textTheme: text,
      dividerColor: AppColors.line,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.tiffany,
          foregroundColor: AppColors.onTiffany,
          padding: padding,
          shape: shape,
          textStyle: label,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.neon,
          side: const BorderSide(color: AppColors.tiffany, width: 1.5),
          padding: padding,
          shape: shape,
          textStyle: label,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.text,
          textStyle: text.labelLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      popupMenuTheme: const PopupMenuThemeData(color: AppColors.panel),
    );
  }
}
