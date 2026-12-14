import 'package:material_ui/material_ui.dart';

import '../core/l10n/app_lang.dart';

enum AppStatus { testing, published }

class StudioApp {
  const StudioApp({
    required this.name,
    required this.packageId,
    required this.icon,
    required this.fallbackIcon,
    required this.accent,
    required this.category,
    required this.tagline,
    required this.tags,
    required this.privacyUrl,
    this.status = AppStatus.testing,
  });

  final String name;
  final String packageId;

  /// Шлях до іконки в assets/icons/.
  final String icon;

  /// Показується, якщо іконку не знайдено.
  final IconData fallbackIcon;
  final Color accent;
  final LText category;
  final LText tagline;
  final List<LText> tags;

  /// Відносний шлях (сторінка з web/) або повний https-URL.
  final String privacyUrl;
  final AppStatus status;

  String get playUrl =>
      'https://play.google.com/store/apps/details?id=$packageId';
}

/// Щоб додати новий застосунок — додай запис сюди та іконку в assets/icons/.
/// Коли застосунок вийде в продакшен — зміни status на AppStatus.published.
const studioApps = <StudioApp>[
  StudioApp(
    name: 'Pocket Brain',
    packageId: 'com.mironyuk.pocket_brain',
    icon: 'assets/icons/pocket_brain.png',
    fallbackIcon: Icons.sticky_note_2_rounded,
    accent: Color(0xFF4FC3C0),
    category: LText(uk: 'Продуктивність', en: 'Productivity'),
    tagline: LText(
      uk: 'Задачі, нотатки й тижневий план в одному місці.',
      en: 'Tasks, notes and a weekly planner in one place.',
    ),
    tags: [
      LText(uk: 'Задачі', en: 'Tasks'),
      LText(uk: 'Нотатки', en: 'Notes'),
      LText(uk: 'План тижня', en: 'Week plan'),
    ],
    privacyUrl: 'pocket-brain/privacy.html',
  ),
  StudioApp(
    name: 'Slotly',
    packageId: 'com.mironyuk.slotly',
    icon: 'assets/icons/slotly.png',
    fallbackIcon: Icons.event_available_rounded,
    accent: Color(0xFF3FB8AF),
    category: LText(uk: 'Бізнес', en: 'Business'),
    tagline: LText(
      uk: 'Запис і база клієнтів для майстрів краси.',
      en: 'Bookings and a client base for beauty masters.',
    ),
    tags: [
      LText(uk: 'Календар', en: 'Calendar'),
      LText(uk: 'Клієнти', en: 'Clients'),
      LText(uk: 'Фінанси', en: 'Finances'),
    ],
    privacyUrl: 'slotly/privacy.html',
  ),
  StudioApp(
    name: 'Lumina',
    packageId: 'ua.mironyuk.lumina',
    icon: 'assets/icons/lumina.png',
    fallbackIcon: Icons.account_balance_wallet_rounded,
    accent: Color(0xFF2E9E8F),
    category: LText(uk: 'Фінанси', en: 'Finance'),
    tagline: LText(
      uk: 'Бюджет і витрати — просто, наочно, без зайвого.',
      en: 'Budget and expenses — simple, clear, no clutter.',
    ),
    tags: [
      LText(uk: 'Витрати', en: 'Expenses'),
      LText(uk: 'Бюджети', en: 'Budgets'),
      LText(uk: 'Аналітика', en: 'Analytics'),
    ],
    // Політика вже опублікована в окремому репозиторії lumina-legal.
    privacyUrl: 'https://mironalikc.github.io/lumina-legal/privacy.html',
  ),
  StudioApp(
    name: 'Mint Brain',
    packageId: 'com.mironyuk.mint_brain',
    icon: 'assets/icons/mint_brain.png',
    fallbackIcon: Icons.grid_on_rounded,
    accent: Color(0xFF5CC9A7),
    category: LText(uk: 'Гра · Судоку', en: 'Game · Sudoku'),
    tagline: LText(
      uk: "Спокійне судоку з щоденним пазлом і м'ятним дизайном.",
      en: 'Calm sudoku with a daily puzzle and a mint design.',
    ),
    tags: [
      LText(uk: '4 рівні', en: '4 levels'),
      LText(uk: 'Щоденний пазл', en: 'Daily puzzle'),
      LText(uk: 'Статистика', en: 'Stats'),
    ],
    privacyUrl: 'mint-brain/privacy.html',
  ),
  StudioApp(
    name: 'Cyber Brick',
    packageId: 'com.mironyuk.cyber_brick',
    icon: 'assets/icons/cyber_brick.png',
    fallbackIcon: Icons.videogame_asset_rounded,
    accent: Color(0xFFF2B925),
    category: LText(uk: 'Гра · Ретро', en: 'Game · Retro'),
    tagline: LText(
      uk: 'Класична цеглинкова аркада з LCD-екраном, як у дитинстві.',
      en: 'The classic brick arcade with an LCD look, like back in the day.',
    ),
    tags: [
      LText(uk: 'Аркада', en: 'Arcade'),
      LText(uk: 'Рекорди', en: 'High scores'),
      LText(uk: 'Щоденні нагороди', en: 'Daily rewards'),
    ],
    privacyUrl: 'cyber-brick/privacy.html',
  ),
];
