import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../data/studio_apps.dart';
import 'app_icon.dart';

/// Телефон зі справжнім скриншотом застосунку.
class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key, required this.app, this.shot = 0, required this.width});

  final StudioApp app;
  final int shot;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      image: true,
      label: context.s.shotOf.replaceAll('{app}', app.name),
      child: PhoneShell(
        width: width,
        child: Image.asset(
          app.shots[shot].of(context.lang),
          fit: BoxFit.fitWidth,
          alignment: Alignment.topCenter,
          excludeFromSemantics: true,
          filterQuality: FilterQuality.medium,
          gaplessPlayback: true,
          errorBuilder: (_, _, _) => Center(
            child: AppIcon(app: app, size: width * 0.4),
          ),
        ),
      ),
    );
  }
}

/// Корпус телефону з будь-яким вмістом на екрані.
class PhoneShell extends StatelessWidget {
  const PhoneShell({super.key, required this.width, required this.child});

  final double width;
  final Widget child;

  /// Пропорції екрана iPhone.
  static const _ratio = 2.17;

  static double heightFor(double width) => width * _ratio;

  @override
  Widget build(BuildContext context) {
    final bezel = width * 0.028;
    final radius = width * 0.15;
    return Container(
      width: width,
      height: heightFor(width),
      padding: EdgeInsets.all(bezel),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0F0F),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: const Color(0xFF3B4746), width: 1.2),
        boxShadow: const [
          BoxShadow(color: Color(0x40000000), blurRadius: 36, offset: Offset(0, 18)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - bezel),
        child: ColoredBox(color: const Color(0xFFF7F9FC), child: child),
      ),
    );
  }
}
