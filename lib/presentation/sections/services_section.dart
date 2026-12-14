import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../widgets/equal_height_grid.dart';
import '../widgets/responsive.dart';
import '../widgets/section_header.dart';

/// Послуги для замовників: сітка карток із неоновою рамкою, як у Syject.
class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  static const _stack = [
    'Flutter',
    'Dart',
    'Bloc / Cubit',
    'Clean Architecture',
    'Hive',
    'Supabase',
    'RevenueCat',
    'Google Play',
    'App Store',
  ];

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      color: AppColors.bgDeep,
      child: ContentBox(
        maxWidth: 1280,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 96),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(title: s.servicesTitle, subtitle: s.servicesSubtitle),
              const SizedBox(height: 56),
              EqualHeightGrid(
                columnsFor: (w) => w >= 1000
                    ? 4
                    : w >= 560
                        ? 2
                        : 1,
                children: [for (final item in s.services) _ServiceCard(item: item)],
              ),
              const SizedBox(height: 56),
              Text(
                s.stackTitle.toUpperCase(),
                style: textTheme.labelLarge?.copyWith(
                  color: AppColors.tiffany,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final tech in _stack)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: AppColors.line),
                      ),
                      child: Text(tech, style: textTheme.labelLarge),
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

class _ServiceCard extends StatefulWidget {
  const _ServiceCard({required this.item});

  final ServiceItem item;

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        constraints: const BoxConstraints(minHeight: 240),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.panel : Colors.transparent,
          border: Border.all(color: AppColors.tiffany, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: AppColors.tiffany.withValues(alpha: _hovered ? 0.25 : 0),
              blurRadius: 28,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title.toUpperCase(), style: AppTheme.heading(size: 17, height: 1.3)),
                const SizedBox(height: 14),
                Text(
                  item.text,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textMuted,
                        height: 1.55,
                      ),
                ),
                const SizedBox(height: 24),
              ],
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Icon(item.icon, size: 44, color: AppColors.neon),
            ),
          ],
        ),
      ),
    );
  }
}
