import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/links.dart';
import '../widgets/responsive.dart';

/// Банер для збору тестувальників (потрібно 12 для виходу в продакшен).
class TestersSection extends StatelessWidget {
  const TestersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final textTheme = Theme.of(context).textTheme;
    final mobile = context.isMobile;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          s.testersTitle.toUpperCase(),
          style: AppTheme.heading(size: mobile ? 22 : 30, color: AppColors.onTiffany),
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Text(
            s.testersText,
            style: textTheme.titleMedium?.copyWith(
              color: AppColors.onTiffany.withValues(alpha: 0.8),
              height: 1.5,
            ),
          ),
        ),
      ],
    );

    final button = FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.onTiffany,
        foregroundColor: AppColors.neon,
      ),
      onPressed: () => Links.mail(subject: s.testerMailSubject),
      icon: const Icon(Icons.mail_rounded, size: 20),
      label: Text(s.testersCta.toUpperCase()),
    );

    return ContentBox(
      maxWidth: 1280,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 96),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(mobile ? 28 : 48),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.neon, AppColors.tiffany],
            ),
          ),
          child: context.isMobile || context.isTablet
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [content, const SizedBox(height: 28), button],
                )
              : Row(
                  children: [Expanded(child: content), const SizedBox(width: 32), button],
                ),
        ),
      ),
    );
  }
}
