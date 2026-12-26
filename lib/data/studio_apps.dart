import 'package:material_ui/material_ui.dart';

import '../core/l10n/app_lang.dart';

enum AppStatus { preparing, testing, published }

class StudioApp {
  const StudioApp({
    required this.name,
    required this.packageId,
    required this.icon,
    required this.fallbackIcon,
    required this.field,
    required this.ink,
    required this.category,
    required this.tagline,
    required this.features,
    required this.shots,
    required this.privacyUrl,
    this.caseUrl,
    this.status = AppStatus.testing,
    this.playable = false,
  });

  final String name;
  final String packageId;

  /// Шлях до іконки в assets/icons/.
  final String icon;

  /// Показується, якщо іконку не знайдено.
  final IconData fallbackIcon;

  /// Колір панелі застосунку та тексту на ній.
  final Color field;
  final Color ink;
  final LText category;
  final LText tagline;
  final List<LText> features;

  /// Скриншоти з assets/shots/: перший — головний, другий — позаду.
  final List<LText> shots;

  /// Відносний шлях (сторінка з web/) або повний https-URL.
  final String privacyUrl;

  /// Сторінка кейсу з web/; null — кейсу ще немає.
  final LText? caseUrl;
  final AppStatus status;

  /// Є міні-версія гри просто на сайті.
  final bool playable;

  bool get published => status == AppStatus.published;

  String get playUrl => 'https://play.google.com/store/apps/details?id=$packageId';
}

LText _same(String path) => LText(uk: path, en: path);

/// Щоб додати новий застосунок — додай запис сюди, іконку в assets/icons/
/// та скриншоти в assets/shots/.
/// Коли застосунок вийде в продакшен — зміни status на AppStatus.published.
/// Перші три показуються великими панелями, решта — парами.
final studioApps = <StudioApp>[
  const StudioApp(
    name: 'Pocket Brain',
    packageId: 'com.mironyuk.pocket_brain',
    icon: 'assets/icons/pocket_brain.png',
    fallbackIcon: Icons.sticky_note_2_rounded,
    field: Color(0xFF0ABAB5),
    ink: Color(0xFF06211F),
    category: LText(uk: 'Планувальник і нотатки', en: 'Planner and notes'),
    tagline: LText(
      uk: 'Планувальник, який розуміє «лікар завтра о\u00A015:00».',
      en: 'A planner that understands “doctor tomorrow at\u00A03\u00A0pm”.',
    ),
    features: [
      LText(
        uk: 'Дата, час і нагадування беруться прямо з тексту',
        en: 'Date, time and reminder are taken from what you type',
      ),
      LText(
        uk: 'Місяць, тиждень і день в одному календарі',
        en: 'Month, week and day in one calendar',
      ),
      LText(uk: 'Без акаунта й реклами', en: 'No account, no ads'),
    ],
    shots: [
      LText(uk: 'assets/shots/pocket_day_uk.jpg', en: 'assets/shots/pocket_day_en.jpg'),
      LText(uk: 'assets/shots/pocket_add_uk.jpg', en: 'assets/shots/pocket_add_en.jpg'),
    ],
    privacyUrl: 'pocket-brain/privacy.html',
  ),
  StudioApp(
    name: 'Slotly',
    packageId: 'com.mironyuk.slotly',
    icon: 'assets/icons/slotly.png',
    fallbackIcon: Icons.event_available_rounded,
    field: const Color(0xFFCDE84A),
    ink: const Color(0xFF17190F),
    category: const LText(uk: 'Для майстрів краси', en: 'For beauty professionals'),
    tagline: const LText(
      uk: 'Записи, клієнти й дохід майстра в одному телефоні.',
      en: 'Bookings, clients and income on one phone.',
    ),
    features: const [
      LText(uk: 'Календар записів із нагадуваннями', en: 'Booking calendar with reminders'),
      LText(uk: 'База клієнтів з історією та нотатками', en: 'Client base with history and notes'),
      LText(uk: 'Фінанси й шаблони повідомлень', en: 'Finances and message templates'),
    ],
    shots: [_same('assets/shots/slotly_1.jpg'), _same('assets/shots/slotly_2.jpg')],
    privacyUrl: 'slotly/privacy.html',
    caseUrl: const LText(uk: 'slotly/', en: 'en/slotly/'),
  ),
  StudioApp(
    name: 'Lumina',
    packageId: 'ua.mironyuk.lumina',
    icon: 'assets/icons/lumina.png',
    fallbackIcon: Icons.account_balance_wallet_rounded,
    field: const Color(0xFF0C6B61),
    ink: const Color(0xFFF0FAF9),
    category: const LText(uk: 'Особисті фінанси', en: 'Personal finance'),
    tagline: const LText(
      uk: 'Показує, скільки можна витратити сьогодні.',
      en: 'Shows how much you can spend today.',
    ),
    features: const [
      LText(uk: 'Денний ліміт рахується сам', en: 'The daily limit works itself out'),
      LText(uk: 'Бюджети за категоріями та цілі', en: 'Category budgets and savings goals'),
      LText(uk: 'Сканування чеків на пристрої', en: 'On-device receipt scanning'),
    ],
    shots: [_same('assets/shots/lumina_today.jpg'), _same('assets/shots/lumina_categories.jpg')],
    // Політика вже опублікована в окремому репозиторії lumina-legal.
    privacyUrl: 'https://mironalikc.github.io/lumina-legal/privacy.html',
    // Коли почнеться закритий тест, прибери цей рядок.
    status: AppStatus.preparing,
  ),
  StudioApp(
    name: 'Mint Brain',
    packageId: 'com.mironyuk.mint_brain',
    icon: 'assets/icons/mint_brain.png',
    fallbackIcon: Icons.grid_on_rounded,
    field: const Color(0xFFE3F4EC),
    ink: const Color(0xFF06211F),
    category: const LText(uk: 'Гра, судоку', en: 'Game, sudoku'),
    tagline: const LText(
      uk: 'Спокійне судоку з щоденним пазлом.',
      en: 'Calm sudoku with a daily puzzle.',
    ),
    features: const [
      LText(uk: 'Чотири рівні складності та статистика', en: 'Four difficulty levels and stats'),
    ],
    shots: [_same('assets/shots/mint_brain.jpg')],
    privacyUrl: 'mint-brain/privacy.html',
  ),
  StudioApp(
    name: 'Cyber Brick',
    packageId: 'com.mironyuk.cyber_brick',
    icon: 'assets/icons/cyber_brick.png',
    fallbackIcon: Icons.videogame_asset_rounded,
    field: const Color(0xFFFFC91F),
    ink: const Color(0xFF231A00),
    category: const LText(uk: 'Гра, ретро-аркада', en: 'Game, retro arcade'),
    tagline: const LText(
      uk: 'Цеглинки на LCD-екрані, як у дитинстві.',
      en: 'Bricks on an LCD screen, like back in the day.',
    ),
    features: const [LText(uk: 'Рекорди й щоденні нагороди', en: 'High scores and daily rewards')],
    shots: [_same('assets/shots/cyber_brick.jpg')],
    privacyUrl: 'cyber-brick/privacy.html',
    playable: true,
  ),
];
