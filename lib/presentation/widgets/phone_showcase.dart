import 'package:material_ui/material_ui.dart';

import '../../data/studio_apps.dart';
import 'phone_carousel.dart';
import 'responsive.dart';

/// Карусель телефонів, зрізана нижнім краєм блоку.
class PhoneShowcase extends StatefulWidget {
  const PhoneShowcase({super.key});

  /// Починаємо з другого: перший і так стоїть великою панеллю одразу під каруселлю.
  static final apps = [...studioApps.skip(1), studioApps.first];

  @override
  State<PhoneShowcase> createState() => _PhoneShowcaseState();
}

class _PhoneShowcaseState extends State<PhoneShowcase> {
  /// Тло повторює колір застосунку, що спереду.
  Color _field = PhoneShowcase.apps.first.field;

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
                  apps: PhoneShowcase.apps,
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
