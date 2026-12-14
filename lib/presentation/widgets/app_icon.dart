import 'package:material_ui/material_ui.dart';

import '../../data/studio_apps.dart';

/// Іконка застосунку з запасним варіантом, якщо файлу немає.
class AppIcon extends StatelessWidget {
  const AppIcon({super.key, required this.app, this.size = 64});

  final StudioApp app;
  final double size;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(size * 0.24);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: app.accent.withValues(alpha: 0.28),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Image.asset(
          app.icon,
          width: size,
          height: size,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.medium,
          errorBuilder: (_, _, _) => Container(
            width: size,
            height: size,
            color: app.accent,
            child: Icon(app.fallbackIcon, color: Colors.white, size: size * 0.5),
          ),
        ),
      ),
    );
  }
}
