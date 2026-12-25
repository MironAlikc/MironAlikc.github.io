import 'package:flutter_test/flutter_test.dart';
import 'package:miron_studio/core/utils/task_parser.dart';

void main() {
  // П'ятниця, 25 грудня 2026, 12:00.
  final now = DateTime(2026, 12, 25, 12);

  void check(String text, String title, int offset, String? time) => test(text, () {
    final task = TaskParser.parse(text, now);
    expect((task.title, task.dayOffset, task.time), (title, offset, time));
  });

  check('Лікар завтра о 15:00', 'Лікар', 1, '15:00');
  check('Лікар післязавтра', 'Лікар', 2, null);
  check('Тренування в п’ятницю о 18:30', 'Тренування', 7, '18:30');
  check('Зустріч у понеділок о 9', 'Зустріч', 3, '09:00');
  check('Подзвонити о 7 вечора', 'Подзвонити', 0, '19:00');
  check('Подзвонити о 9', 'Подзвонити', 1, '09:00');
  check('Купити 3 квітки', 'Купити 3 квітки', 0, null);
  check('Doctor tomorrow at 3 pm', 'Doctor', 1, '15:00');
  check('Workout on Friday at 6:30 pm', 'Workout', 7, '18:30');
  check('Flight at 12 am', 'Flight', 1, '00:00');
  check('Код 99:99', 'Код 99:99', 0, null);
  check('', '', 0, null);
}
