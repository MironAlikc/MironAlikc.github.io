import 'package:material_ui/material_ui.dart';

import '../../data/studio_apps.dart';

/// Іконка застосунку з запасним варіантом, якщо файлу немає.
class AppIcon extends StatelessWidget {
  const AppIcon({super.key, required this.app, this.size = 64});

  final StudioApp app;
  final double size;

  @override
  Widget build(BuildContext context) {
    // Біла рамка відділяє іконку від панелі того ж кольору.
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.24),
        child: Image.asset(
          app.icon,
          width: size,
          height: size,
          fit: BoxFit.cover,
          excludeFromSemantics: true,
          filterQuality: FilterQuality.medium,
          errorBuilder: (_, _, _) => Container(
            width: size,
            height: size,
            color: app.field,
            child: Icon(app.fallbackIcon, color: app.ink, size: size * 0.5),
          ),
        ),
      ),
    );
  }
}
