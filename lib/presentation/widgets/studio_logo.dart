import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';

/// Логотип: бірюзовий квадрат зі скругленням і літерою M + назва.
class StudioLogo extends StatelessWidget {
  const StudioLogo({super.key, this.showName = true});

  final bool showName;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.neon, AppColors.tiffany],
            ),
            boxShadow: [
              BoxShadow(color: AppColors.tiffany.withValues(alpha: 0.4), blurRadius: 16),
            ],
          ),
          child: Text(
            'M',
            style: AppTheme.heading(size: 20, weight: FontWeight.w800, color: AppColors.onTiffany),
          ),
        ),
        if (showName) ...[
          const SizedBox(width: 12),
          Text.rich(
            const TextSpan(
              children: [
                TextSpan(text: 'MIRON'),
                TextSpan(text: ' STUDIO', style: TextStyle(color: AppColors.tiffany)),
              ],
            ),
            style: AppTheme.heading(size: 16, letterSpacing: 1),
          ),
        ],
      ],
    );
  }
}
