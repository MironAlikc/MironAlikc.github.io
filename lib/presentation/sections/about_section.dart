import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../data/studio_apps.dart';
import '../widgets/responsive.dart';
import '../widgets/section_header.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final textTheme = Theme.of(context).textTheme;
    final stacked = context.isMobile || context.isTablet;

    final stats = Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        _Stat(value: '${studioApps.length}', label: s.statApps),
        _Stat(value: 'FLUTTER', label: s.statPlatforms),
        _Stat(value: 'UA', label: s.statCity),
      ],
    );

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: s.aboutTitle, subtitle: s.aboutSubtitle),
        const SizedBox(height: 24),
        Text(
          s.aboutText,
          style: textTheme.titleMedium?.copyWith(color: AppColors.textMuted, height: 1.7),
        ),
      ],
    );

    return ContentBox(
      maxWidth: 1280,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 96),
        child: stacked
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [text, const SizedBox(height: 40), stats],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(flex: 6, child: text),
                  const SizedBox(width: 64),
                  Expanded(flex: 5, child: stats),
                ],
              ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 190,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(border: Border.all(color: AppColors.line, width: 1.5)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // scaleDown — щоб довгі значення («FLUTTER») не переносились по літерах.
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(value, maxLines: 1, style: AppTheme.heading(size: 26)),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}
