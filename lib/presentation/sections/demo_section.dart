import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/l10n/extra_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/task_parser.dart';
import '../widgets/heading.dart';
import '../widgets/phone_frame.dart';
import '../widgets/responsive.dart';

/// Живе демо Pocket Brain: текст ліворуч одразу стає справою на телефоні.
class DemoSection extends StatefulWidget {
  const DemoSection({super.key});

  @override
  State<DemoSection> createState() => _DemoSectionState();
}

class _DemoSectionState extends State<DemoSection> {
  final _input = TextEditingController();
  final _focus = FocusNode();
  AppLang? _lang;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_lang == context.lang) return;
    // Приклад перекладаємо разом із сайтом, а власний текст людини не чіпаємо.
    final previous = _lang;
    final index = previous == null
        ? 0
        : X.demoExamples.indexWhere((e) => e.of(previous) == _input.text);
    _lang = context.lang;
    if (index >= 0) _input.text = X.demoExamples[index].of(context.lang);
  }

  @override
  void dispose() {
    _input.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _clear() {
    _input.clear();
    _focus.requestFocus();
  }

  void _use(String example) => _input.value = TextEditingValue(
    text: example,
    selection: TextSelection.collapsed(offset: example.length),
  );

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color, width: width),
    );

    final controls = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(X.demoTitle.of(lang)),
        const SizedBox(height: 16),
        Text(X.demoText.of(lang), style: AppTheme.body(size: 18)),
        const SizedBox(height: 28),
        TextField(
          controller: _input,
          focusNode: _focus,
          maxLength: 60,
          style: AppTheme.body(size: 19, weight: FontWeight.w600, color: AppColors.text),
          cursorColor: AppColors.neon,
          decoration: InputDecoration(
            labelText: X.demoHint.of(lang),
            labelStyle: AppTheme.body(),
            floatingLabelStyle: AppTheme.body(color: AppColors.neon),
            counterText: '',
            suffixIcon: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: IconButton(
                tooltip: X.demoClear.of(lang),
                color: AppColors.textMuted,
                onPressed: _clear,
                icon: const Icon(Icons.backspace_outlined),
              ),
            ),
            filled: true,
            fillColor: AppColors.panel,
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
            enabledBorder: border(const Color(0xFF3A6B67), 1.5),
            focusedBorder: border(AppColors.neon, 2),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final example in X.demoExamples)
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.panel,
                  foregroundColor: AppColors.text,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                ),
                onPressed: () => _use(example.of(lang)),
                child: Text(example.of(lang)),
              ),
          ],
        ),
      ],
    );

    final phone = PhoneShell(
      width: 272,
      child: ValueListenableBuilder(
        valueListenable: _input,
        builder: (context, value, _) =>
            _TaskScreen(text: value.text, task: TaskParser.parse(value.text, DateTime.now())),
      ),
    );

    return ContentBox(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: context.sectionPadding),
        child: context.isMobile
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  controls,
                  const SizedBox(height: 40),
                  Center(child: phone),
                ],
              )
            : Row(
                children: [
                  Expanded(flex: 5, child: Center(child: phone)),
                  const SizedBox(width: 40),
                  Expanded(flex: 7, child: controls),
                ],
              ),
      ),
    );
  }
}

/// Спрощений екран створення справи.
class _TaskScreen extends StatelessWidget {
  const _TaskScreen({required this.text, required this.task});

  final String text;
  final ParsedTask task;

  static const _ink = Color(0xFF14201F);
  static const _muted = Color(0xFF5C6B6A);

  static const _monthsUk = [
    'січ.', 'лют.', 'бер.', 'квіт.', 'трав.', 'черв.', //
    'лип.', 'серп.', 'вер.', 'жовт.', 'лист.', 'груд.',
  ];
  static const _monthsEn = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  static const _daysUk = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Нд'];
  static const _daysEn = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  String _date(AppLang lang) {
    final d = task.date;
    return switch (lang) {
      AppLang.uk =>
        '${task.dayOffset == 0
            ? 'Сьогодні'
            : task.dayOffset == 1
            ? 'Завтра'
            : _daysUk[d.weekday - 1]}, ${d.day} ${_monthsUk[d.month - 1]}',
      AppLang.en =>
        '${task.dayOffset == 0
            ? 'Today'
            : task.dayOffset == 1
            ? 'Tomorrow'
            : _daysEn[d.weekday - 1]}, ${d.day} ${_monthsEn[d.month - 1]}',
    };
  }

  /// Текст із підсвіченими датою й часом, як у застосунку.
  TextSpan _highlighted(TextStyle style) {
    final spans = <TextSpan>[];
    var from = 0;
    for (final (start, end) in task.ranges) {
      if (start < from) continue;
      spans
        ..add(TextSpan(text: text.substring(from, start)))
        ..add(
          TextSpan(
            text: text.substring(start, end),
            style: const TextStyle(backgroundColor: Color(0xFFB5EBE7)),
          ),
        );
      from = end;
    }
    spans.add(TextSpan(text: text.substring(from)));
    return TextSpan(style: style, children: spans);
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final time = task.time;
    final titleStyle = AppTheme.body(size: 17, weight: FontWeight.w700, color: _ink, height: 1.45);

    return MediaQuery.withNoTextScaling(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 36, 14, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 6),
              child: Text(X.demoScreen.of(lang), style: AppTheme.heading(size: 18, color: _ink)),
            ),
            const SizedBox(height: 16),
            _Card(
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 76),
                child: text.trim().isEmpty
                    ? Text(X.demoHint.of(lang), style: titleStyle.copyWith(color: _muted))
                    : Text.rich(_highlighted(titleStyle)),
              ),
            ),
            const SizedBox(height: 10),
            _Card(
              child: Semantics(
                liveRegion: true,
                child: Column(
                  children: [
                    _row(Icons.calendar_today_rounded, X.demoDate.of(lang), _date(lang), true),
                    const Divider(height: 17, color: Color(0xFFE6ECEB)),
                    _row(
                      Icons.schedule_rounded,
                      X.demoTime.of(lang),
                      time ?? X.demoNoTime.of(lang),
                      time != null,
                    ),
                    const Divider(height: 17, color: Color(0xFFE6ECEB)),
                    _row(
                      Icons.notifications_active_outlined,
                      X.demoReminder.of(lang),
                      (time != null ? X.demoYes : X.demoNo).of(lang),
                      time != null,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(IconData icon, String label, String value, bool active) {
    return Row(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: active ? const Color(0xFFD5F3F1) : const Color(0xFFEDF1F1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 17, color: active ? const Color(0xFF067A76) : _muted),
        ),
        const SizedBox(width: 9),
        Text(
          label,
          style: AppTheme.body(size: 13, weight: FontWeight.w600, color: _ink, height: 1.2),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.right,
            style: AppTheme.body(
              size: 13,
              weight: active ? FontWeight.w700 : FontWeight.w500,
              color: active ? _ink : _muted,
              height: 1.2,
            ),
          ),
        ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
      child: child,
    );
  }
}
