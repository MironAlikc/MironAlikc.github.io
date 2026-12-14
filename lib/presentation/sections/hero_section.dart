import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../data/studio_apps.dart';
import '../widgets/app_icon.dart';
import '../widgets/responsive.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onOrder, required this.onApps});

  final VoidCallback onOrder;
  final VoidCallback onApps;

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final mobile = context.isMobile;
    final stacked = mobile || context.isTablet;
    final textTheme = Theme.of(context).textTheme;
    final screenH = MediaQuery.sizeOf(context).height;

    final wordmark = LayoutBuilder(
      builder: (context, box) {
        // Розмір підбирається під ширину, як велике «SYJECT».
        final size = (box.maxWidth / 6.2).clamp(40.0, 128.0);
        return Text(
          'MIRON\nSTUDIO',
          style: AppTheme.heading(size: size, weight: FontWeight.w800, height: 1.0),
        );
      },
    );

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          s.heroBadge.toUpperCase(),
          style: textTheme.labelLarge?.copyWith(
            color: AppColors.tiffany,
            letterSpacing: 2,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 20),
        wordmark,
        const SizedBox(height: 32),
        Container(width: mobile ? 140 : 260, height: 2, color: AppColors.tiffany),
        const SizedBox(height: 28),
        Text(
          s.heroTagline,
          // Звичайний шрифт (Manrope), щоб головним лишалося «MIRON STUDIO».
          style: textTheme.titleLarge?.copyWith(
            fontSize: mobile ? 18 : 22,
            color: AppColors.neon,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            s.heroText,
            style: textTheme.titleMedium?.copyWith(color: AppColors.textMuted, height: 1.6),
          ),
        ),
        const SizedBox(height: 36),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            FilledButton.icon(
              onPressed: onOrder,
              icon: const Icon(Icons.arrow_forward_rounded, size: 20),
              label: Text(s.heroCtaOrder.toUpperCase()),
            ),
            OutlinedButton.icon(
              onPressed: onApps,
              icon: const Icon(Icons.apps_rounded, size: 20),
              label: Text(s.heroCtaApps.toUpperCase()),
            ),
          ],
        ),
      ],
    );

    return ConstrainedBox(
      // На десктопі перший екран займає майже всю висоту вікна.
      constraints: BoxConstraints(minHeight: stacked ? 0 : screenH - 80),
      child: ContentBox(
        maxWidth: 1280,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: mobile ? 48 : 80),
          child: stacked
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [text, const SizedBox(height: 56), const _IconCloud()],
                )
              : Row(
                  children: [
                    Expanded(flex: 6, child: text),
                    const SizedBox(width: 48),
                    const Expanded(flex: 4, child: _IconCloud()),
                  ],
                ),
        ),
      ),
    );
  }
}

/// Іконки застосунків «плавають» у неоновому колі.
class _IconCloud extends StatefulWidget {
  const _IconCloud();

  @override
  State<_IconCloud> createState() => _IconCloudState();
}

class _IconCloudState extends State<_IconCloud> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  )..repeat(reverse: true);

  // Позиції (0..1) та розмір кожної іконки.
  static const _layout = [
    (x: 0.10, y: 0.14, size: 92.0),
    (x: 0.58, y: 0.08, size: 80.0),
    (x: 0.36, y: 0.42, size: 112.0),
    (x: 0.08, y: 0.64, size: 76.0),
    (x: 0.64, y: 0.62, size: 88.0),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: context.isMobile ? 1.1 : 1,
      child: LayoutBuilder(
        builder: (context, box) {
          final scale = (box.maxWidth / 420).clamp(0.6, 1.0);
          return Stack(
            children: [
              // Неонове коло на фоні
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.tiffany.withValues(alpha: 0.5), width: 2),
                    gradient: RadialGradient(
                      colors: [
                        AppColors.tiffany.withValues(alpha: 0.22),
                        AppColors.bg.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              ),
              AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final t = Curves.easeInOut.transform(_controller.value);
                  return Stack(
                    children: [
                      for (var i = 0; i < studioApps.length && i < _layout.length; i++)
                        Positioned(
                          left: _layout[i].x * box.maxWidth,
                          // Сусідні іконки рухаються у протифазі.
                          top: _layout[i].y * box.maxHeight + (i.isEven ? t : 1 - t) * 12,
                          child: AppIcon(app: studioApps[i], size: _layout[i].size * scale),
                        ),
                    ],
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
