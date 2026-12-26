import 'app_lang.dart';

/// Тексти інтерактивних блоків: вікно застосунку, демо, гра, конструктор, питання.
abstract final class X {
  static const close = LText(uk: 'Закрити', en: 'Close');
  static const details = LText(uk: 'Детальніше: {app}', en: 'More about {app}');
  static const caseLink = LText(uk: 'Як ми його створили', en: 'How we built it');
  static const nextScreen = LText(uk: 'Наступний екран', en: 'Next screen');
  static const screenOf = LText(uk: 'Екран {n} з {total}', en: 'Screen {n} of {total}');

  // Демо Pocket Brain
  static const demoTitle = LText(uk: 'Спробуйте просто тут', en: 'Try it right here');
  static const demoText = LText(
    uk:
        'Напишіть справу звичайними словами. Pocket Brain сам знайде в тексті дату й час. '
        'Це спрощене демо: у застосунку можливостей більше.',
    en:
        'Write a task in plain words. Pocket Brain finds the date and time in the text. '
        'This is a simplified demo: the app can do more.',
  );
  static const demoHint = LText(uk: 'Що потрібно зробити?', en: 'What do you need to do?');
  static const demoClear = LText(uk: 'Очистити', en: 'Clear');
  static const demoExamples = [
    LText(uk: 'Лікар завтра о 15:00', en: 'Doctor tomorrow at 3 pm'),
    LText(uk: 'Тренування в п’ятницю о 18:30', en: 'Workout on Friday at 6:30 pm'),
    LText(uk: 'Купити квіти сьогодні', en: 'Buy flowers today'),
  ];
  static const demoScreen = LText(uk: 'Створити', en: 'New task');
  static const demoDate = LText(uk: 'Дата', en: 'Date');
  static const demoTime = LText(uk: 'Час', en: 'Time');
  static const demoReminder = LText(uk: 'Нагадування', en: 'Reminder');
  static const demoNoTime = LText(uk: 'Не задано', en: 'Not set');
  static const demoYes = LText(uk: 'Так', en: 'Yes');
  static const demoNo = LText(uk: 'Ні', en: 'No');

  // Світ із пікселів
  /// Описи фігур для скрінрідера, у порядку `VoxelShape`.
  static const worldLabels = [
    LText(
      uk: 'Об’ємна планета, складена з кубиків-пікселів',
      en: 'A 3D planet made of pixel cubes',
    ),
    LText(
      uk: 'Об’ємний логотип MirPixel із кубиків-пікселів',
      en: 'The MirPixel logo in 3D, made of pixel cubes',
    ),
    LText(uk: 'Об’ємний телефон із кубиків-пікселів', en: 'A 3D phone made of pixel cubes'),
  ];
  static const worldShapes = [
    LText(uk: 'Планета', en: 'Planet'),
    LText(uk: 'Логотип', en: 'Logo'),
    LText(uk: 'Телефон', en: 'Phone'),
  ];
  static const worldHint = LText(
    uk: 'Білий піксель на планеті: це ми, в Україні. Покрутіть її або натисніть.',
    en: 'The white pixel on the planet is us, in Ukraine. Spin it or tap it.',
  );

  // Гра
  static const play = LText(uk: 'Зіграти тут', en: 'Play here');
  static const gameScore = LText(uk: 'РАХУНОК', en: 'SCORE');
  static const gameLines = LText(uk: 'ЛІНІЇ', en: 'LINES');
  static const gameSpeed = LText(uk: 'ШВИДКІСТЬ', en: 'SPEED');
  static const gameNext = LText(uk: 'ДАЛІ', en: 'NEXT');
  static const gameOver = LText(uk: 'Гру завершено', en: 'Game over');
  static const gamePaused = LText(uk: 'Пауза', en: 'Paused');
  static const gameAgain = LText(uk: 'Грати ще', en: 'Play again');
  static const gameResume = LText(uk: 'Продовжити', en: 'Resume');
  static const gamePause = LText(uk: 'Пауза', en: 'Pause');
  static const gameLeft = LText(uk: 'Ліворуч', en: 'Left');
  static const gameRight = LText(uk: 'Праворуч', en: 'Right');
  static const gameDown = LText(uk: 'Вниз', en: 'Down');
  static const gameRotate = LText(uk: 'Повернути', en: 'Rotate');
  static const gameDrop = LText(uk: 'Скинути', en: 'Drop');
  static const gameKeys = LText(
    uk: 'Клавіатура: стрілки, пробіл скидає фігуру, P ставить на паузу.',
    en: 'Keyboard: arrows to move, space to drop, P to pause.',
  );

  // Конструктор
  static const builderTitle = LText(uk: 'Зберіть свій застосунок', en: 'Put your app together');
  static const builderText = LText(
    uk: 'Натисніть, що вам потрібно, і подивіться, як складається екран. Потім надішліть нам.',
    en: 'Tap what you need and watch the screen come together. Then send it to us.',
  );
  static const builderPlatforms = LText(uk: 'Де працюватиме', en: 'Where it runs');
  static const builderDesign = LText(uk: 'Дизайн', en: 'Design');
  static const builderFeatures = LText(uk: 'Що має вміти', en: 'What it should do');
  static const builderDesignNeeded = LText(uk: 'Потрібен', en: 'Needed');
  static const builderDesignReady = LText(uk: 'Уже є', en: 'Already have it');
  static const builderPhoneTitle = LText(uk: 'Ваш застосунок', en: 'Your app');
  static const builderEmpty = LText(
    uk: 'Виберіть функції, і вони з’являться тут',
    en: 'Pick features and they will appear here',
  );
  static const builderSend = LText(uk: 'Надіслати нам', en: 'Send it to us');
  static const builderCopy = LText(uk: 'Скопіювати опис', en: 'Copy the summary');
  static const builderCopied = LText(uk: 'Опис скопійовано', en: 'Summary copied');
  static const builderCopyFailed = LText(uk: 'Не вдалося скопіювати', en: 'Could not copy');
  static const builderIdea = LText(uk: 'Коротко про ідею', en: 'The idea in short');

  /// Подробиці послуг у тому ж порядку, що й `S.services`.
  static const serviceDetails = [
    [
      LText(uk: 'Проєктуємо екрани та шлях користувача', en: 'Screens and user flow'),
      LText(uk: 'Пишемо застосунок для Android та iOS', en: 'The app for Android and iOS'),
      LText(
        uk: 'Даємо робочі версії, щоб ви перевіряли по дорозі',
        en: 'Working builds, so you can check along the way',
      ),
    ],
    [
      LText(uk: 'Структура й макети всіх екранів', en: 'Structure and layouts of every screen'),
      LText(uk: 'Світла й темна теми', en: 'Light and dark themes'),
      LText(uk: 'Іконка застосунку', en: 'App icon'),
    ],
    [
      LText(uk: 'Опис і скриншоти для сторінки', en: 'Listing text and screenshots'),
      LText(uk: 'Сторінка політики конфіденційності', en: 'Privacy policy page'),
      LText(uk: 'Закрите тестування перед релізом', en: 'Closed testing before launch'),
    ],
    [
      LText(uk: 'Нові функції та екрани', en: 'New features and screens'),
      LText(
        uk: 'Підписки через RevenueCat, реклама через AdMob',
        en: 'Subscriptions with RevenueCat, ads with AdMob',
      ),
      LText(
        uk: 'Оновлення під нові версії Android та iOS',
        en: 'Updates for new Android and iOS versions',
      ),
    ],
  ];

  static const faqTitle = LText(uk: 'Часті питання', en: 'Common questions');
  static const faq = [
    (
      LText(uk: 'З чого почати, якщо є лише ідея?', en: 'Where do I start with just an idea?'),
      LText(
        uk:
            'Цього досить. Напишіть, що має робити застосунок і для кого він. '
            'Ми поставимо запитання й запропонуємо перший крок.',
        en:
            'That is enough. Tell us what the app should do and who it is for. '
            'We will ask questions and suggest the first step.',
      ),
    ),
    (
      LText(
        uk: 'Чи можна зробити тільки Android або тільки iOS?',
        en: 'Can you build only for Android or only for iOS?',
      ),
      LText(
        uk:
            'Так. Flutter дає обидві платформи з одного коду, тож другу можна додати '
            'пізніше, не переписуючи застосунок.',
        en:
            'Yes. Flutter covers both platforms from one codebase, so the second one '
            'can be added later without a rewrite.',
      ),
    ),
    (
      LText(uk: 'У мене вже є дизайн. Це проблема?', en: 'I already have a design. Is that fine?'),
      LText(
        uk: 'Ні, навпаки. Подивимося макети, підкажемо, чого бракує, і почнемо з розробки.',
        en: 'Yes. We will review the layouts, point out what is missing and start with the code.',
      ),
    ),
    (
      LText(
        uk: 'Чи побачу я застосунок до релізу?',
        en: 'Will I see the app before it is released?',
      ),
      LText(
        uk: 'Так. Під час розробки ви ставите робочі версії на свій телефон і перевіряєте їх.',
        en: 'Yes. During development you install working builds on your phone and try them.',
      ),
    ),
  ];
}
