import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../widgets/responsive.dart';
import '../widgets/studio_logo.dart';

class NavItem {
  const NavItem(this.label, this.onTap);
  final String label;
  final VoidCallback onTap;
}

class NavBar extends StatelessWidget {
  const NavBar({
    super.key,
    required this.items,
    required this.activeIndex,
    required this.onCta,
    required this.elevated,
  });

  final List<NavItem> items;

  /// Індекс активного пункту (-1 — жоден, напр. на першому екрані).
  final int activeIndex;
  final VoidCallback onCta;

  /// true, коли сторінку прокрутили — з'являється лінія знизу.
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final compact = !context.isDesktop;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.bg,
        border: Border(bottom: BorderSide(color: elevated ? AppColors.line : AppColors.bg)),
      ),
      child: ContentBox(
        child: SizedBox(
          height: context.isMobile ? 68 : 80,
          child: Row(
            children: [
              StudioLogo(showName: context.screenWidth >= 350),
              const Spacer(),
              if (!compact) ...[
                for (final (i, item) in items.indexed)
                  TextButton(
                    style: TextButton.styleFrom(
                      foregroundColor: i == activeIndex ? AppColors.neon : AppColors.text,
                    ),
                    onPressed: item.onTap,
                    child: Text(item.label),
                  ),
                const SizedBox(width: 12),
              ],
              const _LangSwitch(),
              if (!compact) ...[
                const SizedBox(width: 16),
                FilledButton(
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                  onPressed: onCta,
                  child: Text(s.navCta),
                ),
              ] else
                PopupMenuButton<VoidCallback>(
                  tooltip: s.navMenu,
                  position: PopupMenuPosition.under,
                  icon: const Icon(Icons.menu_rounded, color: AppColors.text),
                  onSelected: (action) => action(),
                  itemBuilder: (_) => [
                    for (final item in items)
                      PopupMenuItem(
                        value: item.onTap,
                        child: Text(
                          item.label,
                          style: AppTheme.body(weight: FontWeight.w600, color: AppColors.text),
                        ),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Одна кнопка показує мову, на яку можна перемкнутися.
class _LangSwitch extends StatelessWidget {
  const _LangSwitch();

  @override
  Widget build(BuildContext context) {
    final other = context.lang == AppLang.uk ? AppLang.en : AppLang.uk;
    return TextButton(
      onPressed: () => LangScope.select(context, other),
      child: Text(other.label, semanticsLabel: other == AppLang.en ? 'English' : 'Українська'),
    );
  }
}
