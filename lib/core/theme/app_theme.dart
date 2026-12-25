import 'package:material_ui/material_ui.dart';

import '../utils/keyboard_nav.dart';
import 'app_colors.dart';

abstract final class AppTheme {
  /// Широкий шрифт заголовків із кирилицею.
  static const headingFont = 'Unbounded';
  static const bodyFont = 'Manrope';

  static TextStyle heading({
    required double size,
    FontWeight weight = FontWeight.w600,
    Color color = AppColors.text,
    double height = 1.15,
  }) => TextStyle(
    fontFamily: headingFont,
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
    letterSpacing: -size * 0.02,
  );

  static TextStyle body({
    double size = 17,
    FontWeight weight = FontWeight.w400,
    Color color = AppColors.textMuted,
    double height = 1.6,
  }) => TextStyle(
    fontFamily: bodyFont,
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
  );

  /// Рамка кнопки: [normal] у спокої, помітна рамка під час навігації з клавіатури.
  static WidgetStateProperty<BorderSide?> focusSide(Color ring, {BorderSide? normal}) =>
      WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.focused) && KeyboardNav.active
            ? BorderSide(color: ring, width: 3)
            : normal,
      );

  static ThemeData get dark {
    const label = TextStyle(
      fontFamily: bodyFont,
      fontSize: 16,
      fontWeight: FontWeight.w700,
      height: 1.2,
    );
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(14));
    const padding = EdgeInsets.symmetric(horizontal: 24, vertical: 20);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: bodyFont,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.tiffany,
        brightness: Brightness.dark,
        primary: AppColors.tiffany,
        onPrimary: AppColors.onTiffany,
        surface: AppColors.panel,
        onSurface: AppColors.text,
      ),
      scaffoldBackgroundColor: AppColors.bg,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.tiffany,
          foregroundColor: AppColors.onTiffany,
          padding: padding,
          shape: shape,
          textStyle: label,
        ).copyWith(side: focusSide(AppColors.text)),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style:
            OutlinedButton.styleFrom(
              foregroundColor: AppColors.text,
              padding: padding,
              shape: shape,
              textStyle: label,
            ).copyWith(
              side: focusSide(
                AppColors.text,
                normal: const BorderSide(color: Color(0xFF3A6B67), width: 1.5),
              ),
            ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.text,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
          shape: shape,
          textStyle: label.copyWith(fontWeight: FontWeight.w600),
        ).copyWith(side: focusSide(AppColors.neon)),
      ),
      popupMenuTheme: const PopupMenuThemeData(color: AppColors.panel),
    );
  }
}
