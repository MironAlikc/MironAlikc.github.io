import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/theme/app_theme.dart';
import '../../data/studio_apps.dart';
import '../widgets/phone_carousel.dart';
import '../widgets/responsive.dart';

/// Перший екран: хто я, що роблю, і справжні застосунки поруч.
class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onOrder, required this.onApps});

  final VoidCallback onOrder;
  final VoidCallback onApps;

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final mobile = context.isMobile;
    final stacked = mobile || context.isTablet;
    final titleSize = mobile
        ? (context.screenWidth / 11.6).clamp(26.0, 40.0)
        : (context.screenWidth / 27).clamp(38.0, 52.0);

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          headingLevel: 1,
          child: Text(s.heroTitle, style: AppTheme.heading(size: titleSize, height: 1.12)),
        ),
        const SizedBox(height: 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(s.heroText, style: AppTheme.body(size: mobile ? 17 : 19)),
        ),
        const SizedBox(height: 32),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton(onPressed: onOrder, child: Text(s.heroCtaOrder)),
            OutlinedButton(onPressed: onApps, child: Text(s.heroCtaApps)),
          ],
        ),
      ],
    );

    if (stacked) {
      return ContentBox(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: mobile ? 32 : 56),
            text,
            const SizedBox(height: 48),
            SizedBox(height: mobile ? 340 : 480, child: const _Phones()),
          ],
        ),
      );
    }

    final height = (MediaQuery.sizeOf(context).height - 80).clamp(600.0, 820.0);
    return ContentBox(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Positioned.fill(
            child: Align(
              alignment: Alignment.centerRight,
              child: FractionallySizedBox(widthFactor: 0.46, heightFactor: 1, child: _Phones()),
            ),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: height),
            child: Row(
              children: [
                Expanded(
                  flex: 50,
                  child: Padding(padding: const EdgeInsets.symmetric(vertical: 48), child: text),
                ),
                const Spacer(flex: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Карусель телефонів, зрізана нижнім краєм секції.
class _Phones extends StatefulWidget {
  const _Phones();

  @override
  State<_Phones> createState() => _PhonesState();
}

class _PhonesState extends State<_Phones> {
  /// Тло повторює колір застосунку, що спереду.
  Color _field = studioApps.first.field;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth;
        final stacked = !context.isDesktop;
        final edge = context.pagePadding + ((context.screenWidth - 1280) / 2).clamp(0.0, 2000.0);
        final front = (w * 0.56).clamp(160.0, 340.0);
        final back = front * 0.84;
        final spread = (w / 2 - back / 2).clamp(40.0, front * 0.66);
        final top = (box.maxHeight * 0.1).clamp(8.0, 88.0);

        return ClipRect(
          // Зрізаємо лише низ: тіні та краї збоку лишаються цілими.
          clipper: const _BottomClipper(),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                // Ліворуч не заходить на текст, праворуч іде до краю вікна.
                left: stacked ? -context.pagePadding : 0,
                right: -edge,
                top: top + front * 0.8,
                bottom: 0,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 420),
                  decoration: BoxDecoration(
                    color: _field,
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(40)),
                  ),
                ),
              ),
              Positioned.fill(
                child: PhoneCarousel(
                  apps: studioApps,
                  frontWidth: front,
                  spread: spread,
                  top: top,
                  onChanged: (app) => setState(() => _field = app.field),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BottomClipper extends CustomClipper<Rect> {
  const _BottomClipper();

  @override
  Rect getClip(Size size) => Rect.fromLTRB(-200, -200, size.width + 2000, size.height);

  @override
  bool shouldReclip(_BottomClipper oldClipper) => false;
}
