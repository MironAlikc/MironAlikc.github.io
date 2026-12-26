import 'package:material_ui/material_ui.dart';

import 'app_lang.dart';

/// Послуга або крок роботи.
class InfoItem {
  const InfoItem(this.title, this.text, [this.icon]);
  final String title;
  final String text;
  final IconData? icon;
}

/// Усі тексти сайту. Нова мова = ще один const-екземпляр.
class S {
  const S._({
    required this.pageTitle,
    required this.navApps,
    required this.navServices,
    required this.navAbout,
    required this.navContact,
    required this.navCta,
    required this.navMenu,
    required this.heroTitle,
    required this.heroText,
    required this.heroCtaOrder,
    required this.heroCtaApps,
    required this.appsTitle,
    required this.appsText,
    required this.statusPreparing,
    required this.statusTesting,
    required this.statusPublished,
    required this.btnGooglePlay,
    required this.btnBecomeTester,
    required this.btnPrivacy,
    required this.shotOf,
    required this.appPrevious,
    required this.appNext,
    required this.testersTitle,
    required this.testersText,
    required this.testersCta,
    required this.servicesTitle,
    required this.services,
    required this.processTitle,
    required this.process,
    required this.aboutTitle,
    required this.aboutText,
    required this.stackTitle,
    required this.contactTitle,
    required this.contactText,
    required this.contactCta,
    required this.contactCopy,
    required this.contactCopied,
    required this.contactCopyFailed,
    required this.contactMailSubject,
    required this.contactMailBody,
    required this.footerPrivacy,
    required this.testerMailSubject,
    required this.testerMailBody,
  });

  final String pageTitle;
  final String navApps;
  final String navServices;
  final String navAbout;
  final String navContact;
  final String navCta;
  final String navMenu;
  final String heroTitle;
  final String heroText;
  final String heroCtaOrder;
  final String heroCtaApps;
  final String appsTitle;
  final String appsText;
  final String statusPreparing;
  final String statusTesting;
  final String statusPublished;
  final String btnGooglePlay;
  final String btnBecomeTester;
  final String btnPrivacy;

  /// `{app}` замінюється на назву застосунку.
  final String shotOf;
  final String appPrevious;
  final String appNext;
  final String testersTitle;
  final String testersText;
  final String testersCta;
  final String servicesTitle;
  final List<InfoItem> services;
  final String processTitle;
  final List<InfoItem> process;
  final String aboutTitle;
  final String aboutText;
  final String stackTitle;
  final String contactTitle;
  final String contactText;
  final String contactCta;
  final String contactCopy;
  final String contactCopied;
  final String contactCopyFailed;
  final String contactMailSubject;
  final String contactMailBody;
  final String footerPrivacy;
  final String testerMailSubject;

  /// `{app}` замінюється на назву застосунку.
  final String testerMailBody;

  static S of(AppLang lang) => switch (lang) {
    AppLang.uk => _uk,
    AppLang.en => _en,
  };

  static const _uk = S._(
    pageTitle: 'MirPixel: мобільні застосунки на Flutter',
    navApps: 'Застосунки',
    navServices: 'Послуги',
    navAbout: 'Про нас',
    navContact: 'Контакти',
    navCta: 'Обговорити проєкт',
    navMenu: 'Меню',
    heroTitle: 'Застосунки, що вміщаються в кишеню й у життя',
    heroText:
        'Ми MirPixel, студія мобільних застосунків з України. Створюємо власні продукти '
        'й так само уважно зробимо ваш: від ідеї до публікації в Google Play та App Store.',
    heroCtaOrder: 'Обговорити проєкт',
    heroCtaApps: 'Подивитися застосунки',
    appsTitle: 'Наші застосунки',
    appsText: 'П’ять власних продуктів. Кожен ми спроєктували, намалювали й запрограмували самі.',
    statusPreparing: 'Готується до тестування',
    statusTesting: 'Закрите тестування',
    statusPublished: 'У Google Play',
    btnGooglePlay: 'Відкрити в Google Play',
    btnBecomeTester: 'Хочу протестувати',
    btnPrivacy: 'Конфіденційність',
    shotOf: 'Екран застосунку {app}',
    appPrevious: 'Попередній застосунок',
    appNext: 'Наступний застосунок',
    testersTitle: 'Спробуйте раніше за всіх',
    testersText:
        'Застосунки проходять закрите тестування в Google Play або готуються до нього. Напишіть нам, '
        'і ми додамо вашу пошту до списку тестувальників.',
    testersCta: 'Стати тестувальником',
    servicesTitle: 'Що ми зробимо для вас',
    services: [
      InfoItem(
        'Застосунок під ключ',
        'Android та iOS з одного коду на Flutter. Один бюджет замість двох команд.',
        Icons.phone_iphone_rounded,
      ),
      InfoItem(
        'Дизайн інтерфейсу',
        'Зрозумілі екрани для телефонів і планшетів, світла й темна теми.',
        Icons.palette_outlined,
      ),
      InfoItem(
        'Публікація в сторах',
        'Сторінка застосунку, скриншоти, політика конфіденційності, тестування й реліз.',
        Icons.rocket_launch_outlined,
      ),
      InfoItem(
        'Розвиток після запуску',
        'Оновлення, нові функції, підписки та реклама.',
        Icons.trending_up_rounded,
      ),
    ],
    processTitle: 'Як ми працюватимемо',
    process: [
      InfoItem('Розмова', 'Ви розповідаєте про ідею, ми ставимо запитання й пропонуємо рішення.'),
      InfoItem('Дизайн', 'Малюємо екрани, і ви бачите застосунок ще до початку розробки.'),
      InfoItem('Розробка', 'Збираємо робочі версії, які можна поставити на телефон і перевірити.'),
      InfoItem('Реліз', 'Готуємо сторінку в сторі, проходимо перевірку та публікуємо.'),
    ],
    aboutTitle: 'Ідея, дизайн і код в одній студії',
    aboutText:
        'MirPixel створює мобільні застосунки на Flutter. Ми самі проєктуємо, малюємо '
        'й програмуємо, тож дизайн і код не розходяться. Ваш застосунок пройде той самий '
        'шлях, що й наші власні: дизайн, код, тестування, вимоги сторів.',
    stackTitle: 'З чим працюємо',
    contactTitle: 'Маєте ідею застосунку?',
    contactText: 'Напишіть, що він має робити й для кого. Відповімо й запропонуємо, з чого почати.',
    contactCta: 'Написати листа',
    contactCopy: 'Скопіювати пошту',
    contactCopied: 'Пошту скопійовано',
    contactCopyFailed: 'Виділіть адресу вручну',
    contactMailSubject: 'Розробка застосунку',
    contactMailBody: 'Вітаю!\n\nЩо має робити застосунок:\nДля кого він:\nБажаний термін:\n',
    footerPrivacy: 'Політики конфіденційності',
    testerMailSubject: 'Хочу тестувати',
    testerMailBody: 'Привіт! Хочу стати тестувальником {app}.\nМоя пошта Google Play: ',
  );

  static const _en = S._(
    pageTitle: 'MirPixel: mobile apps built with Flutter',
    navApps: 'Apps',
    navServices: 'Services',
    navAbout: 'About us',
    navContact: 'Contact',
    navCta: 'Discuss a project',
    navMenu: 'Menu',
    heroTitle: 'Apps that fit your pocket and your life',
    heroText:
        'We are MirPixel, a mobile app studio from Ukraine. We build our own products '
        'and will take the same care with yours, from idea to Google Play and the App Store.',
    heroCtaOrder: 'Discuss a project',
    heroCtaApps: 'See the apps',
    appsTitle: 'Our apps',
    appsText: 'Five products of our own. We planned, designed and coded each one ourselves.',
    statusPreparing: 'Getting ready for testing',
    statusTesting: 'Closed testing',
    statusPublished: 'On Google Play',
    btnGooglePlay: 'Open in Google Play',
    btnBecomeTester: 'Join testing',
    btnPrivacy: 'Privacy',
    shotOf: '{app} app screen',
    appPrevious: 'Previous app',
    appNext: 'Next app',
    testersTitle: 'Try them before everyone else',
    testersText:
        'The apps are in closed testing on Google Play or getting ready for it. Write to us '
        "and we'll add your email to the tester list.",
    testersCta: 'Become a tester',
    servicesTitle: 'What we can do for you',
    services: [
      InfoItem(
        'A complete app',
        'Android and iOS from one Flutter codebase. One budget instead of two teams.',
        Icons.phone_iphone_rounded,
      ),
      InfoItem(
        'Interface design',
        'Clear screens for phones and tablets, in light and dark themes.',
        Icons.palette_outlined,
      ),
      InfoItem(
        'Store release',
        'Store listing, screenshots, privacy policy, testing and launch.',
        Icons.rocket_launch_outlined,
      ),
      InfoItem(
        'Growth after launch',
        'Updates, new features, subscriptions and ads.',
        Icons.trending_up_rounded,
      ),
    ],
    processTitle: 'How we will work',
    process: [
      InfoItem('Talk', 'You describe the idea, we ask questions and suggest a solution.'),
      InfoItem('Design', 'We draw the screens, so you see the app before development starts.'),
      InfoItem('Development', 'We build working versions you can install on your phone and try.'),
      InfoItem('Release', 'We prepare the store listing, pass the review and publish.'),
    ],
    aboutTitle: 'Idea, design and code in one studio',
    aboutText:
        'MirPixel builds mobile apps with Flutter. We plan, design and code in-house, '
        'so the design and the code stay in step. Your app will go the same way '
        'as our own: design, code, testing, store requirements.',
    stackTitle: 'What we work with',
    contactTitle: 'Have an app idea?',
    contactText:
        "Tell us what it should do and who it's for. We'll reply and suggest where to start.",
    contactCta: 'Write an email',
    contactCopy: 'Copy the address',
    contactCopied: 'Address copied',
    contactCopyFailed: 'Select the address above',
    contactMailSubject: 'App development',
    contactMailBody: 'Hello,\n\nWhat the app should do:\nWho it is for:\nPreferred timeline:\n',
    footerPrivacy: 'Privacy policies',
    testerMailSubject: 'I want to test',
    testerMailBody: 'Hi! I would like to become a tester of {app}.\nMy Google Play email: ',
  );
}
