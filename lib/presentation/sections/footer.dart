import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/links.dart';
import '../../data/studio_apps.dart';
import '../widgets/responsive.dart';
import '../widgets/studio_logo.dart';
import '../widgets/web_link.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.s;

    final contacts = Wrap(
      children: [
        WebLink(uri: Uri.parse('mailto:${Links.email}'), label: Links.email),
        if (Links.telegram case final url?) WebLink(uri: Uri.parse(url), label: 'Telegram'),
        WebLink(uri: Uri.parse(Links.github), label: 'GitHub'),
      ],
    );

    final privacy = Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Text('${s.footerPrivacy}:', style: AppTheme.body(size: 15)),
        ),
        for (final app in studioApps)
          WebLink(uri: Links.page(app.privacyUrl), label: app.name, color: AppColors.textMuted),
      ],
    );

    return ContentBox(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (context.isMobile) ...[
              const StudioLogo(),
              const SizedBox(height: 16),
              contacts,
            ] else
              Row(
                children: [
                  const StudioLogo(),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Align(alignment: Alignment.centerRight, child: contacts),
                  ),
                ],
              ),
            const SizedBox(height: 20),
            const Divider(color: AppColors.line, height: 1),
            const SizedBox(height: 20),
            privacy,
            const SizedBox(height: 12),
            Text('© ${DateTime.now().year} Miron Studio', style: AppTheme.body(size: 15)),
          ],
        ),
      ),
    );
  }
}
