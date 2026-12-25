import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';

/// Логотип: бірюзовий квадрат зі скругленням і літерою M + назва.
class StudioLogo extends StatelessWidget {
  const StudioLogo({super.key, this.showName = true});

  final bool showName;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Miron Studio',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: AppColors.tiffany,
            ),
            child: Text(
              'M',
              style: AppTheme.heading(
                size: 20,
                weight: FontWeight.w700,
                color: AppColors.onTiffany,
              ),
            ),
          ),
          if (showName) ...[
            const SizedBox(width: 12),
            Text('Miron Studio', style: AppTheme.heading(size: 16)),
          ],
        ],
      ),
    );
  }
}
