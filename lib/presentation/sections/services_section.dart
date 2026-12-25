import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/l10n/extra_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../widgets/expand_tile.dart';
import '../widgets/heading.dart';
import '../widgets/responsive.dart';

/// Послуги та порядок роботи — на світлому тлі, щоб відділити їх від вітрини.
class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  static const _bg = Color(0xFFF2FBFA);
  static const _ink = AppColors.onTiffany;
  static const _muted = Color(0xFF3F5B59);
  static const _accent = Color(0xFF067A76);

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final mobile = context.isMobile;

    return ColoredBox(
      color: _bg,
      child: ContentBox(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: context.sectionPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionTitle(s.servicesTitle, color: _ink),
              SizedBox(height: mobile ? 36 : 56),
              Columns(
                count: mobile ? 1 : 2,
                gap: mobile ? 8 : 24,
                children: [
                  for (final (i, item) in s.services.indexed)
                    _Service(item: item, details: X.serviceDetails[i]),
                ],
              ),
              SizedBox(height: context.sectionPadding),
              SectionTitle(s.processTitle, color: _ink),
              SizedBox(height: mobile ? 32 : 48),
              _Process(steps: s.process),
              SizedBox(height: context.sectionPadding),
              SectionTitle(X.faqTitle.of(context.lang), color: _ink),
              SizedBox(height: mobile ? 16 : 28),
              for (final (question, answer) in X.faq)
                _Question(question: question.of(context.lang), answer: answer.of(context.lang)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Послуга: по кліку показує, що до неї входить.
class _Service extends StatelessWidget {
  const _Service({required this.item, required this.details});

  final InfoItem item;
  final List<LText> details;

  @override
  Widget build(BuildContext context) {
    return ExpandTile(
      ink: ServicesSection._accent,
      padding: const EdgeInsets.all(16),
      header: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(item.icon, size: 36, color: ServicesSection._accent),
          const SizedBox(width: 20),
          Expanded(child: _Item(item: item, heading: false)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(72, 4, 16, 16),
        child: Column(
          children: [
            for (final line in details)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 3),
                      child: Icon(Icons.check_rounded, size: 20, color: ServicesSection._accent),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        line.of(context.lang),
                        style: AppTheme.body(color: ServicesSection._ink, height: 1.5),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Question extends StatelessWidget {
  const _Question({required this.question, required this.answer});

  final String question;
  final String answer;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFC9E2DF))),
      ),
      child: ExpandTile(
        ink: ServicesSection._accent,
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 4),
        header: Text(
          question,
          style: AppTheme.body(
            size: 19,
            weight: FontWeight.w700,
            color: ServicesSection._ink,
            height: 1.4,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 48, 24),
          child: Align(
            alignment: Alignment.centerLeft,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Text(answer, style: AppTheme.body(color: ServicesSection._muted)),
            ),
          ),
        ),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({required this.item, this.heading = true});

  final InfoItem item;

  /// Усередині кнопки заголовок не потрібен: скрінрідер має бачити кнопку.
  final bool heading;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          headingLevel: heading ? 3 : null,
          child: Text(
            item.title,
            style: AppTheme.heading(size: 19, color: ServicesSection._ink, height: 1.3),
          ),
        ),
        const SizedBox(height: 10),
        Text(item.text, style: AppTheme.body(color: ServicesSection._muted)),
      ],
    );
  }
}

/// Кроки на одній лінії: горизонтальній на десктопі, вертикальній на телефоні.
class _Process extends StatelessWidget {
  const _Process({required this.steps});

  final List<InfoItem> steps;

  static const _dot = DecoratedBox(
    decoration: BoxDecoration(color: AppColors.tiffany, shape: BoxShape.circle),
    child: SizedBox.square(dimension: 20),
  );

  @override
  Widget build(BuildContext context) {
    if (context.isDesktop) {
      return Stack(
        children: [
          const Positioned(
            left: 0,
            right: 0,
            top: 8,
            child: SizedBox(height: 4, child: ColoredBox(color: AppColors.tiffany)),
          ),
          Columns(
            count: steps.length,
            children: [
              for (final step in steps)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _dot,
                    const SizedBox(height: 24),
                    _Item(item: step),
                  ],
                ),
            ],
          ),
        ],
      );
    }

    return Stack(
      children: [
        const Positioned(
          left: 8,
          top: 6,
          bottom: 0,
          child: SizedBox(width: 4, child: ColoredBox(color: AppColors.tiffany)),
        ),
        Column(
          children: [
            for (final (i, step) in steps.indexed)
              Padding(
                padding: EdgeInsets.only(bottom: i == steps.length - 1 ? 0 : 32),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(padding: EdgeInsets.only(top: 3), child: _dot),
                    const SizedBox(width: 24),
                    Expanded(child: _Item(item: step)),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}
