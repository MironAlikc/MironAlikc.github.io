import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/l10n/extra_strings.dart';
import '../../core/theme/app_theme.dart';

/// Вікно поверх сторінки: закривається хрестиком, Esc або кліком повз нього.
Future<void> showSiteDialog(
  BuildContext context, {
  required String label,
  required Color color,
  required Color ink,
  required Widget child,
  double maxWidth = 960,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: X.close.of(LangScope.of(context)),
    barrierColor: const Color(0xD9071514),
    transitionDuration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 280),
    transitionBuilder: (_, animation, _, child) {
      final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(scale: Tween(begin: 0.94, end: 1.0).animate(curved), child: child),
      );
    },
    pageBuilder: (context, _, _) => SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Semantics(
              scopesRoute: true,
              namesRoute: true,
              explicitChildNodes: true,
              label: label,
              child: Material(
                color: color,
                borderRadius: BorderRadius.circular(28),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  children: [
                    child,
                    Positioned(
                      top: 12,
                      right: 12,
                      child: IconButton(
                        style: IconButton.styleFrom(
                          backgroundColor: ink,
                          foregroundColor: color,
                          minimumSize: const Size.square(44),
                        ).copyWith(side: AppTheme.focusSide(Colors.white)),
                        tooltip: X.close.of(context.lang),
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
