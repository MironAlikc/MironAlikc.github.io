import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/link.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';

/// Текстове посилання. На вебі це справжній `<a href>`:
/// працюють середній клік, «копіювати адресу» й пошукові роботи.
class WebLink extends StatelessWidget {
  const WebLink({super.key, required this.uri, required this.label, this.color, this.icon});

  final Uri uri;
  final String label;
  final Color? color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final style = TextButton.styleFrom(foregroundColor: color)
        .copyWith(side: AppTheme.focusSide(color ?? AppColors.neon));
    return Link(
      uri: uri,
      target: uri.scheme == 'mailto' ? LinkTarget.self : LinkTarget.blank,
      builder: (context, follow) => icon == null
          ? TextButton(style: style, onPressed: follow, child: Text(label))
          : TextButton.icon(
              style: style,
              onPressed: follow,
              icon: Icon(icon, size: 20),
              label: Text(label),
            ),
    );
  }
}
