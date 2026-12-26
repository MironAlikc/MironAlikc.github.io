import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/l10n/extra_strings.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/links.dart';
import '../../data/studio_apps.dart';
import '../game/brick_view.dart';
import 'app_details.dart';
import 'app_icon.dart';
import 'motion.dart';
import 'phone_frame.dart';
import 'responsive.dart';
import 'web_link.dart';

/// Кольорова панель застосунку: опис і телефони зі скриншотами.
class AppPanel extends StatelessWidget {
  const AppPanel({super.key, required this.app, this.reversed = false, this.compact = false});

  final StudioApp app;

  /// Телефони ліворуч, текст праворуч.
  final bool reversed;

  /// Половина ширини: текст зверху, один телефон знизу.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final pad = mobile ? 24.0 : (context.isTablet ? 32.0 : 56.0);
    final stacked = compact || mobile;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: app.field, borderRadius: BorderRadius.circular(28)),
      child: stacked
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  // Однакова висота тексту вирівнює телефони сусідніх панелей.
                  constraints: BoxConstraints(minHeight: compact && !mobile ? 440 : 0),
                  padding: EdgeInsets.fromLTRB(pad, pad, pad, 32),
                  child: AppInfo(app: app, compact: compact),
                ),
                SizedBox(
                  height: 340,
                  child: _OpenDetails(
                    app: app,
                    child: _Shots(app: app),
                  ),
                ),
              ],
            )
          // Висоту задає текст (але не менше 580), телефони займають вільну половину.
          : Stack(
              children: [
                Positioned.fill(
                  child: Align(
                    alignment: reversed ? Alignment.centerLeft : Alignment.centerRight,
                    child: FractionallySizedBox(
                      widthFactor: 0.5,
                      heightFactor: 1,
                      child: _OpenDetails(
                        app: app,
                        child: _Shots(app: app),
                      ),
                    ),
                  ),
                ),
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 580),
                  child: Row(
                    children: [
                      if (reversed) const Spacer(),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(pad),
                          child: AppInfo(app: app),
                        ),
                      ),
                      if (!reversed) const Spacer(),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

/// Опис застосунку з кнопками: у панелі та у вікні застосунку.
class AppInfo extends StatelessWidget {
  const AppInfo({super.key, required this.app, this.compact = false});

  final StudioApp app;
  final bool compact;

  void _primaryAction(S s) {
    if (app.published) {
      Links.openUrl(app.playUrl);
    } else {
      Links.mail(
        subject: '${s.testerMailSubject}: ${app.name}',
        body: s.testerMailBody.replaceAll('{app}', app.name),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final lang = context.lang;
    final ink = app.ink;
    final small = compact || !context.isDesktop;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            AppIcon(app: app, size: 56),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    headingLevel: 3,
                    child: Text(app.name, style: AppTheme.heading(size: 20, color: ink)),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${app.category.of(lang)}. '
                    '${switch (app.status) {
                      AppStatus.preparing => s.statusPreparing,
                      AppStatus.testing => s.statusTesting,
                      AppStatus.published => s.statusPublished,
                    }}',
                    style: AppTheme.body(
                      size: 15,
                      weight: FontWeight.w500,
                      color: ink,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        Text(
          app.tagline.of(lang),
          style: AppTheme.heading(size: small ? 22 : 30, color: ink, height: 1.22),
        ),
        const SizedBox(height: 20),
        for (final feature in app.features)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Icon(Icons.check_rounded, size: 20, color: ink),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    feature.of(lang),
                    style: AppTheme.body(weight: FontWeight.w500, color: ink, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: ink, foregroundColor: app.field),
              onPressed: () => _primaryAction(s),
              child: Text(app.published ? s.btnGooglePlay : s.btnBecomeTester),
            ),
            if (app.playable)
              OutlinedButton(
                style: OutlinedButton.styleFrom(foregroundColor: ink).copyWith(
                  side: AppTheme.focusSide(ink, normal: BorderSide(color: ink, width: 1.5)),
                ),
                onPressed: () => showBrickGame(context),
                child: Text(X.play.of(lang)),
              ),
            if (app.caseUrl case final url?)
              WebLink(uri: Links.page(url.of(lang)), label: X.caseLink.of(lang), color: ink),
            WebLink(uri: Links.page(app.privacyUrl), label: s.btnPrivacy, color: ink),
          ],
        ),
      ],
    );
  }
}

/// Клік по телефонах відкриває вікно застосунку.
class _OpenDetails extends StatelessWidget {
  const _OpenDetails({required this.app, required this.child});

  final StudioApp app;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: X.details.of(context.lang).replaceAll('{app}', app.name),
      excludeSemantics: true,
      onTap: () => showAppDetails(context, app),
      child: HoverLift(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => showAppDetails(context, app),
          child: child,
        ),
      ),
    );
  }
}

/// Один або два телефони, зрізані нижнім краєм панелі.
class _Shots extends StatelessWidget {
  const _Shots({required this.app});

  final StudioApp app;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final two = app.shots.length > 1 && box.maxWidth >= 380;
        final width = two
            ? (box.maxWidth * 0.46).clamp(170.0, 262.0)
            : (box.maxWidth * 0.62).clamp(170.0, 236.0);
        final center = box.maxWidth / 2;
        final tall = box.maxHeight > 400;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            if (two)
              Positioned(
                left: center + 6,
                top: tall ? 120 : 48,
                child: PhoneFrame(app: app, shot: 1, width: width),
              ),
            Positioned(
              left: two ? center - width - 6 : center - width / 2,
              top: tall ? 56 : 0,
              child: PhoneFrame(app: app, width: width),
            ),
          ],
        );
      },
    );
  }
}
