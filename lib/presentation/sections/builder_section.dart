import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/l10n/extra_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/copy_text.dart';
import '../../core/utils/links.dart';
import '../widgets/heading.dart';
import '../widgets/phone_frame.dart';
import '../widgets/responsive.dart';

enum _Platform {
  android('Android'),
  ios('iOS');

  const _Platform(this.label);
  final String label;
}

enum _Feature {
  login(LText(uk: 'Вхід і профіль', en: 'Sign-in and profile'), Icons.person_rounded),
  payments(LText(uk: 'Оплата', en: 'Payments'), Icons.credit_card_rounded),
  calendar(LText(uk: 'Календар', en: 'Calendar'), Icons.calendar_month_rounded),
  map(LText(uk: 'Карта', en: 'Map'), Icons.map_rounded),
  chat(LText(uk: 'Чат', en: 'Chat'), Icons.chat_bubble_rounded),
  photo(LText(uk: 'Фото й камера', en: 'Photos and camera'), Icons.photo_camera_rounded),
  push(LText(uk: 'Сповіщення', en: 'Notifications'), Icons.notifications_rounded),
  stats(LText(uk: 'Статистика', en: 'Statistics'), Icons.bar_chart_rounded);

  const _Feature(this.label, this.icon);
  final LText label;
  final IconData icon;
}

/// Конструктор: вибрані функції одразу з'являються на екрані телефону,
/// а готовий опис іде листом.
class BuilderSection extends StatefulWidget {
  const BuilderSection({super.key});

  @override
  State<BuilderSection> createState() => _BuilderSectionState();
}

class _BuilderSectionState extends State<BuilderSection> {
  final _platforms = {..._Platform.values};
  final _features = {_Feature.login, _Feature.calendar};
  bool _needsDesign = true;
  bool? _copied;

  void _toggle<T>(Set<T> set, T value) => setState(() {
    if (!set.remove(value)) set.add(value);
  });

  /// Останню платформу зняти не можна: застосунок має десь працювати.
  void _togglePlatform(_Platform platform) {
    if (_platforms.length == 1 && _platforms.contains(platform)) return;
    _toggle(_platforms, platform);
  }

  String get _platformText =>
      _Platform.values.where(_platforms.contains).map((p) => p.label).join(' + ');

  String _summary(AppLang lang) {
    final features = _Feature.values.where(_features.contains).map((f) => '- ${f.label.of(lang)}');
    final design = _needsDesign ? X.builderDesignNeeded : X.builderDesignReady;
    return [
      '${X.builderPlatforms.of(lang)}: $_platformText',
      '${X.builderDesign.of(lang)}: ${design.of(lang)}',
      if (features.isNotEmpty) ...['${X.builderFeatures.of(lang)}:', ...features],
      '',
      '${X.builderIdea.of(lang)}:',
      '',
    ].join('\n');
  }

  Future<void> _copy(AppLang lang) async {
    final copied = await copyText(_summary(lang));
    if (!mounted) return;
    setState(() => _copied = copied);
    await Future<void>.delayed(const Duration(seconds: 3));
    if (mounted) setState(() => _copied = null);
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;

    final phone = ExcludeSemantics(
      child: PhoneShell(
        width: 272,
        child: _Preview(platforms: _platformText, features: _features),
      ),
    );

    final choices = [
      for (final f in _Feature.values)
        _Choice(
          label: f.label.of(lang),
          icon: f.icon,
          selected: _features.contains(f),
          onTap: () => _toggle(_features, f),
        ),
    ];

    final controls = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(X.builderTitle.of(lang)),
        const SizedBox(height: 16),
        Text(X.builderText.of(lang), style: AppTheme.body(size: 18)),
        const SizedBox(height: 32),
        _Group(
          title: X.builderPlatforms.of(lang),
          children: [
            for (final p in _Platform.values)
              _Choice(
                label: p.label,
                selected: _platforms.contains(p),
                onTap: () => _togglePlatform(p),
              ),
          ],
        ),
        _Group(
          title: X.builderDesign.of(lang),
          children: [
            _Choice(
              label: X.builderDesignNeeded.of(lang),
              selected: _needsDesign,
              onTap: () => setState(() => _needsDesign = true),
            ),
            _Choice(
              label: X.builderDesignReady.of(lang),
              selected: !_needsDesign,
              onTap: () => setState(() => _needsDesign = false),
            ),
          ],
        ),
        _Group(
          title: X.builderFeatures.of(lang),
          // На телефоні екран стоїть поруч із вибором: зміни видно одразу.
          children: context.isMobile
              ? [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 8,
                          children: choices,
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(width: 124, child: FittedBox(child: phone)),
                    ],
                  ),
                ]
              : choices,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton(
              onPressed: () =>
                  Links.mail(subject: context.s.contactMailSubject, body: _summary(lang)),
              child: Text(X.builderSend.of(lang)),
            ),
            OutlinedButton(
              onPressed: () => _copy(lang),
              child: Semantics(
                liveRegion: true,
                child: Text(
                  switch (_copied) {
                    null => X.builderCopy,
                    true => X.builderCopied,
                    false => X.builderCopyFailed,
                  }.of(lang),
                ),
              ),
            ),
          ],
        ),
      ],
    );

    return ColoredBox(
      color: AppColors.bgDeep,
      child: ContentBox(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: context.sectionPadding),
          child: context.isMobile
              ? controls
              : Row(
                  children: [
                    Expanded(flex: 7, child: controls),
                    const SizedBox(width: 40),
                    Expanded(flex: 5, child: Center(child: phone)),
                  ],
                ),
        ),
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(headingLevel: 3, child: Text(title, style: AppTheme.heading(size: 17))),
          const SizedBox(height: 12),
          Wrap(spacing: 10, runSpacing: 10, children: children),
        ],
      ),
    );
  }
}

/// Кнопка-перемикач конструктора.
class _Choice extends StatelessWidget {
  const _Choice({required this.label, required this.selected, required this.onTap, this.icon});

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final ink = selected ? AppColors.onTiffany : AppColors.text;
    return Semantics(
      toggled: selected,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: selected ? AppColors.tiffany : AppColors.panel,
          foregroundColor: ink,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        ),
        onPressed: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[Icon(icon, size: 20, color: ink), const SizedBox(width: 10)],
            Flexible(child: Text(label)),
          ],
        ),
      ),
    );
  }
}

/// Екран майбутнього застосунку.
class _Preview extends StatelessWidget {
  const _Preview({required this.platforms, required this.features});

  final String platforms;
  final Set<_Feature> features;

  static const _ink = AppColors.onTiffany;
  static const _muted = Color(0xFF4C6664);

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    return MediaQuery.withNoTextScaling(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 28, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(X.builderPhoneTitle.of(lang), style: AppTheme.heading(size: 17, color: _ink)),
            const SizedBox(height: 4),
            Text(platforms, style: AppTheme.body(size: 13, color: _muted, height: 1.3)),
            const SizedBox(height: 14),
            if (features.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 80),
                child: Text(
                  X.builderEmpty.of(lang),
                  textAlign: TextAlign.center,
                  style: AppTheme.body(size: 15, color: _muted),
                ),
              ),
            for (final f in _Feature.values)
              AnimatedSize(
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: features.contains(f)
                    ? _block(f, lang)
                    : const SizedBox(width: double.infinity),
              ),
          ],
        ),
      ),
    );
  }

  Widget _block(_Feature feature, AppLang lang) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Container(
        height: 46,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: AppColors.tiffany,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Icon(feature.icon, size: 18, color: _ink),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                feature.label.of(lang),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.body(size: 14, weight: FontWeight.w600, color: _ink, height: 1.2),
              ),
            ),
            const Icon(Icons.chevron_right_rounded, size: 18, color: _muted),
          ],
        ),
      ),
    );
  }
}
