import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/links.dart';
import '../widgets/responsive.dart';
import '../widgets/studio_logo.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.s;

    final links = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _FooterLink(
          icon: Icons.mail_outline_rounded,
          label: Links.email,
          onTap: () => Links.mail(),
        ),
        _FooterLink(
          icon: Icons.code_rounded,
          label: 'GitHub',
          onTap: () => Links.openUrl(Links.github),
        ),
      ],
    );

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.bg,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: ContentBox(
        maxWidth: 1280,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              context.isMobile
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [const StudioLogo(), const SizedBox(height: 24), links],
                    )
                  : Row(children: [const StudioLogo(), const Spacer(), links]),
              const SizedBox(height: 28),
              Text(
                '© ${DateTime.now().year} Miron Studio · ${s.footerRights}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textMuted,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18, color: AppColors.tiffany),
      label: Text(label),
    );
  }
}
