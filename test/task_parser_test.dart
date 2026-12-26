import 'package:flutter_test/flutter_test.dart';
import 'package:mirpixel/core/utils/task_parser.dart';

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
  check('Лікар завтра в 3 години дня', 'Лікар', 1, '15:00');
  check('Лікар завтра о 3 годині дня', 'Лікар', 1, '15:00');
  check('Лікар завтра о 9 годині', 'Лікар', 1, '09:00');
  check('Літак о 12 ночі', 'Літак', 1, '00:00');
  check('Зустріч у 2 кафе', 'Зустріч у 2 кафе', 0, null);
  check('Зустріч в 5 завтра', 'Зустріч', 1, '05:00');
  check('Зустріч завтра в 5', 'Зустріч', 1, '05:00');
  check('Дзвінок о 15:75', 'Дзвінок о 15:75', 0, null);
  check('П’ятниця 10:00 басейн', 'басейн', 7, '10:00');
  check('Код 99:99', 'Код 99:99', 0, null);
  check('', '', 0, null);
}
