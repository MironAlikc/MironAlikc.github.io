import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../data/studio_apps.dart';
import '../widgets/app_card.dart';
import '../widgets/equal_height_grid.dart';
import '../widgets/responsive.dart';
import '../widgets/section_header.dart';

class AppsSection extends StatelessWidget {
  const AppsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    return ContentBox(
      maxWidth: 1280,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 96),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(title: s.appsTitle, subtitle: s.appsSubtitle),
            const SizedBox(height: 56),
            EqualHeightGrid(
              columnsFor: (w) => w >= 1000
                  ? 3
                  : w >= 640
                      ? 2
                      : 1,
              children: [for (final app in studioApps) AppCard(app: app)],
            ),
          ],
        ),
      ),
    );
  }
}
