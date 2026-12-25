import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/copy_text.dart';
import '../../core/utils/links.dart';
import '../widgets/heading.dart';
import '../widgets/responsive.dart';

/// Головний заклик для замовників.
class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  /// Результат копіювання; null — кнопка у звичайному стані.
  bool? _copied;

  /// Копіювання — для тих, у кого не налаштована поштова програма.
  Future<void> _copy() async {
    final copied = await copyText(Links.email);
    if (!mounted) return;
    setState(() => _copied = copied);
    await Future<void>.delayed(const Duration(seconds: 3));
    if (mounted) setState(() => _copied = null);
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    const ink = AppColors.onTiffany;
    final outlined = OutlinedButton.styleFrom(foregroundColor: ink).copyWith(
      side: AppTheme.focusSide(ink, normal: const BorderSide(color: ink, width: 1.5)),
    );

    final intro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(s.contactTitle, color: ink),
        const SizedBox(height: 20),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            s.contactText,
            style: AppTheme.body(size: 19, weight: FontWeight.w500, color: ink),
          ),
        ),
      ],
    );

    final actions = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: SelectableText(
            Links.email,
            style: AppTheme.heading(size: context.isMobile ? 22 : 30, color: ink),
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: ink, foregroundColor: AppColors.text),
              onPressed: () => Links.mail(subject: s.contactMailSubject, body: s.contactMailBody),
              child: Text(s.contactCta),
            ),
            if (Links.telegram case final url?)
              OutlinedButton(
                style: outlined,
                onPressed: () => Links.openUrl(url),
                child: const Text('Telegram'),
              ),
            OutlinedButton(
              style: outlined,
              onPressed: _copy,
              child: Semantics(
                liveRegion: true,
                child: Text(switch (_copied) {
                  null => s.contactCopy,
                  true => s.contactCopied,
                  false => s.contactCopyFailed,
                }),
              ),
            ),
          ],
        ),
      ],
    );

    return ColoredBox(
      color: AppColors.tiffany,
      child: ContentBox(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: context.sectionPadding),
          child: context.isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(child: intro),
                    const SizedBox(width: 72),
                    Expanded(child: actions),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [intro, const SizedBox(height: 32), actions],
                ),
        ),
      ),
    );
  }
}
