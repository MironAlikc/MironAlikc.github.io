import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import 'responsive.dart';

/// Великий заголовок широким шрифтом + тонка неонова лінія + підзаголовок.
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.subtitle, this.big = false});

  final String title;
  final String? subtitle;

  /// Ще більший заголовок (для блоку контактів).
  final bool big;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final size = switch ((big, mobile)) {
      (true, true) => 38.0,
      (true, false) => 72.0,
      (false, true) => 32.0,
      (false, false) => 56.0,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title.toUpperCase(), style: AppTheme.heading(size: size, height: 1.1)),
        const SizedBox(height: 24),
        Container(width: mobile ? 120 : 200, height: 2, color: AppColors.tiffany),
        if (subtitle != null) ...[
          const SizedBox(height: 20),
          Text(
            subtitle!,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.tiffany,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ],
    );
  }
}
