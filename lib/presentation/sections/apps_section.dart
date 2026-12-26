import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/links.dart';
import '../../data/studio_apps.dart';
import '../widgets/app_panel.dart';
import '../widgets/heading.dart';
import '../widgets/motion.dart';
import '../widgets/phone_showcase.dart';
import '../widgets/responsive.dart';

/// Вітрина: карусель телефонів, три великі панелі, далі ігри парою і запрошення до тестування.
class AppsSection extends StatelessWidget {
  const AppsSection({super.key});

  static const _large = 3;

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final small = studioApps.skip(_large).toList();
    const gap = SizedBox(height: 24, width: 24);
    final intro = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(s.appsTitle),
        const SizedBox(height: 16),
        Text(s.appsText, style: AppTheme.body(size: 18)),
      ],
    );

    return ColoredBox(
      color: AppColors.bgDeep,
      child: ContentBox(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: context.sectionPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (context.isDesktop)
                SizedBox(
                  height: 640,
                  child: Row(
                    children: [
                      Expanded(child: intro),
                      const SizedBox(width: 32),
                      const Expanded(child: PhoneShowcase()),
                    ],
                  ),
                )
              else ...[
                intro,
                const SizedBox(height: 24),
                SizedBox(height: context.isMobile ? 400 : 520, child: const PhoneShowcase()),
              ],
              gap,
              for (final (i, app) in studioApps.take(_large).indexed) ...[
                Reveal(
                  child: AppPanel(app: app, reversed: i.isOdd),
                ),
                gap,
              ],
              if (context.isMobile)
                for (final app in small) ...[Reveal(child: AppPanel(app: app, compact: true)), gap]
              else
                for (var i = 0; i < small.length; i += 2) ...[
                  Row(
                    children: [
                      Expanded(
                        child: Reveal(child: AppPanel(app: small[i], compact: true)),
                      ),
                      gap,
                      Expanded(
                        child: i + 1 < small.length
                            ? Reveal(child: AppPanel(app: small[i + 1], compact: true))
                            : const SizedBox(),
                      ),
                    ],
                  ),
                  gap,
                ],
              if (studioApps.any((a) => !a.published)) const _Testers(),
            ],
          ),
        ),
      ),
    );
  }
}

/// Запрошення для тестувальників (потрібно 12 для виходу в продакшен).
/// Зникає саме, коли всі застосунки опубліковані.
class _Testers extends StatelessWidget {
  const _Testers();

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final stacked = context.isMobile;

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          headingLevel: 3,
          child: Text(s.testersTitle, style: AppTheme.heading(size: stacked ? 21 : 26)),
        ),
        const SizedBox(height: 12),
        Text(s.testersText, style: AppTheme.body()),
      ],
    );
    final button = OutlinedButton(
      onPressed: () => Links.mail(subject: s.testerMailSubject),
      child: Text(s.testersCta),
    );

    return Padding(
      padding: const EdgeInsets.only(top: 32),
      child: stacked
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [text, const SizedBox(height: 24), button],
            )
          : Row(
              children: [
                Expanded(child: text),
                const SizedBox(width: 48),
                button,
              ],
            ),
    );
  }
}
