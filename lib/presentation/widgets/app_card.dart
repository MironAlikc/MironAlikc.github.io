import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/links.dart';
import '../../data/studio_apps.dart';
import 'app_icon.dart';

class AppCard extends StatefulWidget {
  const AppCard({super.key, required this.app});

  final StudioApp app;

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _hovered = false;

  void _openPrivacy() {
    final url = widget.app.privacyUrl;
    url.startsWith('http') ? Links.openUrl(url) : Links.openSitePage(url);
  }

  void _primaryAction(S s) {
    final app = widget.app;
    if (app.status == AppStatus.published) {
      Links.openUrl(app.playUrl);
    } else {
      Links.mail(
        subject: '${s.testerMailSubject}: ${app.name}',
        body: s.testerMailBody.replaceAll('{app}', app.name),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = widget.app;
    final lang = context.lang;
    final s = context.s;
    final textTheme = Theme.of(context).textTheme;
    final published = app.status == AppStatus.published;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hovered ? -6 : 0, 0),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.panel : AppColors.card,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: _hovered ? AppColors.neon : AppColors.cardBorder,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.tiffany.withValues(alpha: _hovered ? 0.25 : 0.0),
              blurRadius: _hovered ? 32 : 18,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        // spaceBetween притискає кнопки до низу, коли сітка вирівнює висоту ряду.
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppIcon(app: app),
                    const Spacer(),
                    _StatusChip(
                      label: published ? s.statusPublished : s.statusTesting,
                      published: published,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  app.name,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.cardInk,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  app.category.of(lang),
                  style: textTheme.labelLarge?.copyWith(
                    color: AppColors.cardAccent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  app.tagline.of(lang),
                  style: textTheme.bodyLarge?.copyWith(color: AppColors.cardMuted, height: 1.45),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [for (final tag in app.tags) _Tag(tag.of(lang))],
                ),
                const SizedBox(height: 24),
              ],
            ),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                FilledButton.icon(
                  onPressed: () => _primaryAction(s),
                  icon: Icon(
                    published ? Icons.shop_rounded : Icons.science_rounded,
                    size: 18,
                  ),
                  label: Text(published ? s.btnGooglePlay : s.btnBecomeTester),
                ),
                TextButton(
                  style: TextButton.styleFrom(foregroundColor: AppColors.cardInk),
                  onPressed: _openPrivacy,
                  child: Text(s.btnPrivacy),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label, required this.published});

  final String label;
  final bool published;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: published ? AppColors.cardTag : AppColors.testingBg,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: published ? AppColors.cardAccent : AppColors.testingText,
            ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.cardTag,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(color: AppColors.cardInk),
      ),
    );
  }
}
