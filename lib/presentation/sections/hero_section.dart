import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/theme/app_theme.dart';
import '../voxel/pixel_world.dart';
import '../widgets/responsive.dart';

/// Перший екран: хто ми, що робимо, і світ із пікселів поруч.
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
            const SizedBox(height: 40),
            const Center(child: PixelWorld(maxSize: 520)),
            const SizedBox(height: 56),
          ],
        ),
      );
    }

    final height = (MediaQuery.sizeOf(context).height - 80).clamp(600.0, 820.0);
    return ContentBox(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: height),
        child: Row(
          children: [
            Expanded(
              child: Padding(padding: const EdgeInsets.symmetric(vertical: 48), child: text),
            ),
            const SizedBox(width: 32),
            // Під сценою ще кнопки й підпис, тому вона нижча за екран.
            Expanded(child: PixelWorld(maxSize: height - 170)),
          ],
        ),
      ),
    );
  }
}
