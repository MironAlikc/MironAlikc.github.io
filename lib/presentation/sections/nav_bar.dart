import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/theme/app_colors.dart';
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
    final mobile = context.isMobile;
    final compact = mobile || context.isTablet;
    final labelStyle = Theme.of(context).textTheme.labelLarge;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: AppColors.bg.withValues(alpha: 0.96),
        border: Border(
          bottom: BorderSide(color: elevated ? AppColors.line : Colors.transparent),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: ContentBox(
          maxWidth: 1280,
          child: SizedBox(
            height: 80,
            child: Row(
              children: [
                StudioLogo(showName: context.screenWidth > 380),
                const Spacer(),
                if (!compact) ...[
                  for (var i = 0; i < items.length; i++)
                    TextButton(
                      onPressed: items[i].onTap,
                      child: Text(
                        items[i].label.toUpperCase(),
                        style: labelStyle?.copyWith(
                          letterSpacing: 1,
                          fontWeight: FontWeight.w600,
                          color: i == activeIndex ? AppColors.neon : AppColors.text,
                        ),
                      ),
                    ),
                  const SizedBox(width: 16),
                ],
                const _LangSwitch(),
                if (!compact) ...[
                  const SizedBox(width: 16),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                    ),
                    onPressed: onCta,
                    child: Text(s.navCta.toUpperCase()),
                  ),
                ],
                if (compact)
                  PopupMenuButton<VoidCallback>(
                    icon: const Icon(Icons.menu_rounded, color: AppColors.neon),
                    onSelected: (action) => action(),
                    itemBuilder: (_) => [
                      for (final item in items)
                        PopupMenuItem(value: item.onTap, child: Text(item.label)),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LangSwitch extends StatelessWidget {
  const _LangSwitch();

  @override
  Widget build(BuildContext context) {
    final current = context.lang;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final lang in AppLang.values)
            GestureDetector(
              onTap: () => LangScope.select(context, lang),
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: lang == current ? AppColors.tiffany : Colors.transparent,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text(
                    lang.label,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: lang == current ? AppColors.onTiffany : AppColors.textMuted,
                        ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
