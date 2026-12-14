import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/links.dart';
import '../widgets/responsive.dart';
import '../widgets/section_header.dart';

/// «Є ідея застосунку?» — головний заклик для замовників.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final textTheme = Theme.of(context).textTheme;
    final stacked = context.isMobile || context.isTablet;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: s.contactTitle, big: true),
        const SizedBox(height: 28),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            s.contactText,
            style: textTheme.titleMedium?.copyWith(color: AppColors.textMuted, height: 1.6),
          ),
        ),
        const SizedBox(height: 32),
        Wrap(
          spacing: 20,
          runSpacing: 16,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            FilledButton.icon(
              onPressed: () => Links.mail(subject: s.contactMailSubject),
              icon: const Icon(Icons.mail_rounded, size: 20),
              label: Text(s.contactCta.toUpperCase()),
            ),
            SelectableText(
              Links.email,
              style: textTheme.titleMedium?.copyWith(
                color: AppColors.neon,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );

    return Container(
      width: double.infinity,
      color: AppColors.bgDeep,
      child: ContentBox(
        maxWidth: 1280,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 112),
          child: stacked
              ? content
              : Row(
                  children: [
                    Expanded(flex: 7, child: content),
                    const SizedBox(width: 48),
                    const Expanded(flex: 4, child: _BigLogo()),
                  ],
                ),
        ),
      ),
    );
  }
}

/// Великий знак «M» у неоновому колі — замість логотипа Syject.
class _BigLogo extends StatelessWidget {
  const _BigLogo();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.neon, AppColors.tiffany],
          ),
          boxShadow: [
            BoxShadow(color: AppColors.tiffany.withValues(alpha: 0.35), blurRadius: 80),
          ],
        ),
        child: LayoutBuilder(
          builder: (context, box) => Center(
            child: Text(
              'M',
              style: AppTheme.heading(
                size: box.maxWidth * 0.5,
                weight: FontWeight.w800,
                color: AppColors.bgDeep,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
