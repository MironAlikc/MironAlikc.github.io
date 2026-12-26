/// Справа, розібрана зі звичайного тексту.
class ParsedTask {
  const ParsedTask({
    required this.title,
    required this.date,
    required this.dayOffset,
    required this.ranges,
    this.hour,
    this.minute,
  });

  final String title;
  final DateTime date;

  /// 0 — сьогодні, 1 — завтра.
  final int dayOffset;
  final int? hour;
  final int? minute;

  /// Знайдені в тексті дата й час: їх підсвічуємо.
  final List<(int, int)> ranges;

  String? get time =>
      hour == null ? null : '${'$hour'.padLeft(2, '0')}:${'$minute'.padLeft(2, '0')}';
}

/// Спрощений розбір дати й часу для демо на сайті (українська та англійська).
abstract final class TaskParser {
  static RegExp _word(String body) =>
      RegExp('(?<![\\p{L}\\p{N}])(?:$body)(?![\\p{L}\\p{N}])', caseSensitive: false, unicode: true);

  static final _days = [
    (_word('післязавтра|day after tomorrow'), 2),
    (_word('завтра|tomorrow'), 1),
    (_word('сьогодні|today'), 0),
  ];

  /// Індекс + 1 = DateTime.weekday.
  static final _weekdays = [
    for (final day in const [
      'понеділок|monday',
      'вівторок|tuesday',
      'серед[ау]|wednesday',
      'четвер|thursday',
      'п[\'’ʼ]?ятниц[яю]|friday',
      'субот[ау]|saturday',
      'неділ[яю]|sunday',
    ])
      _word('(?:(?:у|в|on)\\s+)?(?:$day)'),
  ];

  static const _names = 'am|pm|ночі|ранку|дня|вечора';
  static const _hours = r'\s*годин[аиіу]';
  static const _part = '(?:\\s*($_names))?';
  static final _times = [
    _word('(?:(?:о|об|в|у|at)\\s+)?(\\d{1,2}):(\\d{2})$_part'),
    _word('(?:о|об|в|у|at)\\s+(\\d{1,2})()$_hours$_part'),
    _word('(?:(?:о|об|в|у|at)\\s+)?(\\d{1,2})()(?:$_hours)?\\s*($_names)'),
    // Після «15:» година вже розібрана вище: «15:75» — це не час.
    _word('(?:о|об|at)\\s+(\\d{1,2})()()(?!:\\d)'),
    // «У 2 кафе» — не час, а «в 5 завтра» — час.
    _word('(?:в|у)\\s+(\\d{1,2})()()(?!:\\d)(?!\\s+(?!завтра|післязавтра|сьогодні|[ву]\\s)\\p{L})'),
  ];

  static ParsedTask parse(String text, DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    final ranges = <(int, int)>[];

    int? offset;
    for (final (pattern, days) in _days) {
      final match = pattern.firstMatch(text);
      if (match == null) continue;
      offset = days;
      ranges.add((match.start, match.end));
      break;
    }
    if (offset == null) {
      for (final (i, pattern) in _weekdays.indexed) {
        final match = pattern.firstMatch(text);
        if (match == null) continue;
        // Сьогоднішній день тижня означає наступний тиждень.
        offset = (i + 1 - now.weekday + 6) % 7 + 1;
        ranges.add((match.start, match.end));
        break;
      }
    }

    int? hour, minute;
    for (final pattern in _times) {
      final match = pattern.firstMatch(text);
      if (match == null) continue;
      final part = match[3]?.toLowerCase();
      var h = int.parse(match[1]!);
      final m = int.tryParse(match[2]!) ?? 0;
      if (const {'pm', 'дня', 'вечора'}.contains(part) && h < 12) h += 12;
      if (const {'am', 'ранку', 'ночі'}.contains(part) && h == 12) h = 0;
      if (h > 23 || m > 59) continue;
      (hour, minute) = (h, m);
      ranges.add((match.start, match.end));
      break;
    }

    // Лише час: сьогодні, а якщо він уже минув — завтра.
    if (offset == null && hour != null) {
      offset = hour * 60 + minute! > now.hour * 60 + now.minute ? 0 : 1;
    }
    offset ??= 0;
    ranges.sort((a, b) => a.$1.compareTo(b.$1));

    final title = StringBuffer();
    var from = 0;
    for (final (start, end) in ranges) {
      if (start > from) title.write(text.substring(from, start));
      from = end > from ? end : from;
    }
    title.write(text.substring(from));

    return ParsedTask(
      title: title.toString().replaceAll(RegExp(r'\s+'), ' ').trim(),
      date: DateTime(today.year, today.month, today.day + offset),
      dayOffset: offset,
      hour: hour,
      minute: minute,
      ranges: ranges,
    );
  }
}
