import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import 'responsive.dart';

/// Заголовок секції: у DOM це справжній h2.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.color = AppColors.text});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      headingLevel: 2,
      child: Text(
        text,
        style: AppTheme.heading(size: context.isMobile ? 28 : 44, color: color),
      ),
    );
  }
}
