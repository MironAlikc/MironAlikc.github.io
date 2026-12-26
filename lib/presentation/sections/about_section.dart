import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../voxel/pixel_world.dart';
import '../widgets/heading.dart';
import '../widgets/responsive.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  static const _stack = [
    'Flutter',
    'Dart',
    'Bloc',
    'Clean Architecture',
    'Hive',
    'Drift',
    'Supabase',
    'RevenueCat',
    'AdMob',
    'Google Play',
    'App Store',
  ];

  @override
  Widget build(BuildContext context) {
    final s = context.s;

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(s.aboutTitle),
        const SizedBox(height: 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Text(s.aboutText, style: AppTheme.body(size: 19)),
        ),
      ],
    );

    final stack = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(headingLevel: 3, child: Text(s.stackTitle, style: AppTheme.heading(size: 19))),
        const SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final tech in _stack)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.panel,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  tech,
                  style: AppTheme.body(
                    size: 16,
                    weight: FontWeight.w600,
                    color: AppColors.text,
                    height: 1.3,
                  ),
                ),
              ),
          ],
        ),
      ],
    );

    return ContentBox(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: context.sectionPadding),
        child: context.isDesktop
            ? Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [text, const SizedBox(height: 48), stack],
                    ),
                  ),
                  const SizedBox(width: 56),
                  const Expanded(child: PixelWorld()),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  text,
                  const SizedBox(height: 32),
                  const Center(child: PixelWorld()),
                  const SizedBox(height: 56),
                  stack,
                ],
              ),
      ),
    );
  }
}
