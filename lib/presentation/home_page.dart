import 'package:material_ui/material_ui.dart';

import '../core/l10n/app_lang.dart';
import '../core/theme/app_colors.dart';
import 'sections/about_section.dart';
import 'sections/apps_section.dart';
import 'sections/contact_section.dart';
import 'sections/footer.dart';
import 'sections/hero_section.dart';
import 'sections/nav_bar.dart';
import 'sections/services_section.dart';
import 'sections/testers_section.dart';
import 'widgets/responsive.dart';

/// Секції, між якими перемикають точки справа. Порядок = порядок на сторінці.
enum _Section { home, apps, services, about, contact }

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scroll = ScrollController();
  final _contentKey = GlobalKey();
  final _keys = {for (final s in _Section.values) s: GlobalKey()};

  bool _scrolled = false;
  _Section _active = _Section.home;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  void _onScroll() {
    final scrolled = _scroll.offset > 4;
    final active = _findActive();
    if (scrolled != _scrolled || active != _active) {
      setState(() {
        _scrolled = scrolled;
        _active = active;
      });
    }
  }

  /// Активна секція — остання, чий верх уже піднявся вище 40% екрана.
  /// Позиції рахуються всередині контенту, тому не залежать від кадру прокрутки.
  _Section _findActive() {
    final content = _contentKey.currentContext?.findRenderObject();
    if (content == null || !_scroll.hasClients) return _active;

    final line = _scroll.offset + _scroll.position.viewportDimension * 0.4;
    var result = _Section.home;
    for (final section in _Section.values) {
      final box = _keys[section]!.currentContext?.findRenderObject() as RenderBox?;
      if (box == null) continue;
      final top = box.localToGlobal(Offset.zero, ancestor: content).dy;
      if (top <= line) result = section;
    }
    // Біля самого низу сторінки підсвічуємо останню секцію.
    if (_scroll.position.extentAfter < 40) result = _Section.values.last;
    return result;
  }

  void _scrollTo(_Section section) {
    final target = _keys[section]!.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _scroll
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final showDots = !context.isMobile && !context.isTablet;

    // Пункти меню відповідають секціям, крім першого екрана.
    final navSections = _Section.values.skip(1).toList();
    final navLabels = [s.navApps, s.navServices, s.navAbout, s.navContact];

    return Scaffold(
      body: Column(
        children: [
          NavBar(
            elevated: _scrolled,
            activeIndex: navSections.indexOf(_active),
            onCta: () => _scrollTo(_Section.contact),
            items: [
              for (var i = 0; i < navSections.length; i++)
                NavItem(navLabels[i], () => _scrollTo(navSections[i])),
            ],
          ),
          Expanded(
            child: Stack(
              children: [
                SingleChildScrollView(
                  controller: _scroll,
                  child: Column(
                    key: _contentKey,
                    children: [
                      HeroSection(
                        key: _keys[_Section.home],
                        onOrder: () => _scrollTo(_Section.contact),
                        onApps: () => _scrollTo(_Section.apps),
                      ),
                      AppsSection(key: _keys[_Section.apps]),
                      const TestersSection(),
                      ServicesSection(key: _keys[_Section.services]),
                      AboutSection(key: _keys[_Section.about]),
                      ContactSection(key: _keys[_Section.contact]),
                      const Footer(),
                    ],
                  ),
                ),
                if (showDots)
                  Positioned(
                    right: 24,
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: _DotsNav(
                        count: _Section.values.length,
                        active: _active.index,
                        onTap: (i) => _scrollTo(_Section.values[i]),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Вертикальні точки навігації справа (як у Syject).
class _DotsNav extends StatelessWidget {
  const _DotsNav({required this.count, required this.active, required this.onTap});

  final int count;
  final int active;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < count; i++)
          GestureDetector(
            onTap: () => onTap(i),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: 12,
                  height: i == active ? 28 : 12,
                  decoration: BoxDecoration(
                    color: i == active ? AppColors.neon : AppColors.tiffany.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
