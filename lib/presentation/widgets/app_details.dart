import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/l10n/extra_strings.dart';
import '../../core/theme/app_theme.dart';
import '../../data/studio_apps.dart';
import 'app_panel.dart';
import 'phone_frame.dart';
import 'responsive.dart';
import 'site_dialog.dart';

/// Вікно застосунку: великий телефон із кількома екранами та опис.
Future<void> showAppDetails(BuildContext context, StudioApp app) => showSiteDialog(
  context,
  label: app.name,
  color: app.field,
  ink: app.ink,
  child: _AppDetails(app: app),
);

class _AppDetails extends StatelessWidget {
  const _AppDetails({required this.app});

  final StudioApp app;

  @override
  Widget build(BuildContext context) {
    final wide = !context.isMobile;
    final phone = (MediaQuery.sizeOf(context).height * 0.36).clamp(190.0, 290.0);
    final screens = _Screens(app: app, width: wide ? phone : 200);

    return SingleChildScrollView(
      padding: EdgeInsets.all(wide ? 40 : 24),
      child: wide
          ? Row(
              children: [
                screens,
                SizedBox(width: context.isDesktop ? 56 : 32),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 32),
                    child: AppInfo(app: app),
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(child: screens),
                const SizedBox(height: 28),
                AppInfo(app: app),
              ],
            ),
    );
  }
}

/// Телефон, екрани якого змінюються кліком або кнопкою.
class _Screens extends StatefulWidget {
  const _Screens({required this.app, required this.width});

  final StudioApp app;
  final double width;

  @override
  State<_Screens> createState() => _ScreensState();
}

class _ScreensState extends State<_Screens> {
  int _shot = 0;

  void _next() => setState(() => _shot = (_shot + 1) % widget.app.shots.length);

  @override
  Widget build(BuildContext context) {
    final app = widget.app;
    final total = app.shots.length;
    final phone = AnimatedSwitcher(
      duration: const Duration(milliseconds: 260),
      child: PhoneFrame(key: ValueKey(_shot), app: app, shot: _shot, width: widget.width),
    );
    if (total < 2) return phone;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            excludeFromSemantics: true,
            onTap: _next,
            onHorizontalDragEnd: (_) => _next(),
            child: phone,
          ),
        ),
        const SizedBox(height: 12),
        TextButton.icon(
          style: TextButton.styleFrom(foregroundColor: app.ink)
              .copyWith(side: AppTheme.focusSide(app.ink)),
          onPressed: _next,
          icon: const Icon(Icons.swipe_rounded, size: 20),
          label: Text(
            X.screenOf
                .of(context.lang)
                .replaceAll('{n}', '${_shot + 1}')
                .replaceAll('{total}', '$total'),
            semanticsLabel: X.nextScreen.of(context.lang),
          ),
        ),
      ],
    );
  }
}
