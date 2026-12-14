import 'package:material_ui/material_ui.dart';

import 'app_lang.dart';

class ServiceItem {
  const ServiceItem(this.icon, this.title, this.text);
  final IconData icon;
  final String title;
  final String text;
}

/// Усі тексти сайту. Нова мова = ще один const-екземпляр.
class S {
  const S._({
    required this.navApps,
    required this.navServices,
    required this.navAbout,
    required this.navContact,
    required this.navCta,
    required this.heroBadge,
    required this.heroTagline,
    required this.heroText,
    required this.heroCtaOrder,
    required this.heroCtaApps,
    required this.appsTitle,
    required this.appsSubtitle,
    required this.statusTesting,
    required this.statusPublished,
    required this.btnGooglePlay,
    required this.btnBecomeTester,
    required this.btnPrivacy,
    required this.testersTitle,
    required this.testersText,
    required this.testersCta,
    required this.servicesTitle,
    required this.servicesSubtitle,
    required this.services,
    required this.stackTitle,
    required this.aboutTitle,
    required this.aboutSubtitle,
    required this.aboutText,
    required this.statApps,
    required this.statPlatforms,
    required this.statCity,
    required this.contactTitle,
    required this.contactText,
    required this.contactCta,
    required this.contactMailSubject,
    required this.footerRights,
    required this.testerMailSubject,
    required this.testerMailBody,
  });

  final String navApps;
  final String navServices;
  final String navAbout;
  final String navContact;
  final String navCta;
  final String heroBadge;
  final String heroTagline;
  final String heroText;
  final String heroCtaOrder;
  final String heroCtaApps;
  final String appsTitle;
  final String appsSubtitle;
  final String statusTesting;
  final String statusPublished;
  final String btnGooglePlay;
  final String btnBecomeTester;
  final String btnPrivacy;
  final String testersTitle;
  final String testersText;
  final String testersCta;
  final String servicesTitle;
  final String servicesSubtitle;
  final List<ServiceItem> services;
  final String stackTitle;
  final String aboutTitle;
  final String aboutSubtitle;
  final String aboutText;
  final String statApps;
  final String statPlatforms;
  final String statCity;
  final String contactTitle;
  final String contactText;
  final String contactCta;
  final String contactMailSubject;
  final String footerRights;
  final String testerMailSubject;

  /// `{app}` замінюється на назву застосунку.
  final String testerMailBody;

  static S of(AppLang lang) => switch (lang) {
        AppLang.uk => _uk,
        AppLang.en => _en,
      };

  static const _uk = S._(
    navApps: 'Застосунки',
    navServices: 'Послуги',
    navAbout: 'Про мене',
    navContact: 'Контакти',
    navCta: "Зв'язатися",
    heroBadge: 'Flutter · Android · iOS',
    heroTagline: 'Мобільні застосунки — власні та на замовлення',
    heroText:
        'Незалежна студія з Харкова. Створюю планери, фінанси, CRM для майстрів '
        'та ігри — і допомагаю втілити ваш застосунок від ідеї до публікації.',
    heroCtaOrder: 'Замовити застосунок',
    heroCtaApps: 'Мої застосунки',
    appsTitle: 'Застосунки',
    appsSubtitle: 'Власні продукти студії',
    statusTesting: 'Тестування',
    statusPublished: 'Google Play',
    btnGooglePlay: 'Google Play',
    btnBecomeTester: 'Хочу протестувати',
    btnPrivacy: 'Конфіденційність',
    testersTitle: 'Станьте тестувальником',
    testersText:
        'Застосунки зараз на закритому тестуванні в Google Play. Напишіть мені — '
        'я додам вашу пошту до тестувальників, і ви першими отримаєте нові версії.',
    testersCta: 'Написати на пошту',
    servicesTitle: 'Послуги',
    servicesSubtitle: 'Від ідеї до публікації в сторах',
    services: [
      ServiceItem(Icons.phone_iphone_rounded, 'Мобільні застосунки',
          'Flutter-застосунки для Android та iOS з єдиного коду — швидше й дешевше.'),
      ServiceItem(Icons.palette_outlined, 'Дизайн інтерфейсу',
          'Сучасний, зручний UI, адаптований під телефони, планшети й веб.'),
      ServiceItem(Icons.rocket_launch_outlined, 'Публікація',
          'Google Play та App Store: сторінка, політики, тестування, реліз.'),
      ServiceItem(Icons.auto_graph_rounded, 'Підтримка й розвиток',
          'Оновлення, нові функції, підписки та монетизація після запуску.'),
    ],
    stackTitle: 'Технології',
    aboutTitle: 'Про мене',
    aboutSubtitle: 'Олександр Миронюк',
    aboutText:
        'Flutter-розробник із Харкова. Сам проєктую, програмую та публікую '
        'застосунки для Android та iOS. Пишу на Clean Architecture + Bloc, '
        'дбаю про швидкість, чистий код і зручний дизайн.',
    statApps: 'застосунків',
    statPlatforms: 'Android та iOS',
    statCity: 'Харків, Україна',
    contactTitle: 'Є ідея\nзастосунку?',
    contactText:
        'Розкажіть про неї: що має робити застосунок і для кого. '
        'Я відповім і запропоную, як найкраще її втілити.',
    contactCta: 'Написати',
    contactMailSubject: 'Розробка застосунку',
    footerRights: 'Усі права захищено.',
    testerMailSubject: 'Хочу тестувати',
    testerMailBody:
        'Привіт! Хочу стати тестувальником {app}.\n'
        'Моя пошта Google Play: ',
  );

  static const _en = S._(
    navApps: 'Apps',
    navServices: 'Services',
    navAbout: 'About',
    navContact: 'Contact',
    navCta: 'Get in touch',
    heroBadge: 'Flutter · Android · iOS',
    heroTagline: 'Mobile apps — our own and made to order',
    heroText:
        'An independent studio from Kharkiv, Ukraine. I build planners, finance '
        'tools, CRM for beauty masters and games — and help bring your app from '
        'idea to store release.',
    heroCtaOrder: 'Order an app',
    heroCtaApps: 'My apps',
    appsTitle: 'Apps',
    appsSubtitle: "The studio's own products",
    statusTesting: 'Testing',
    statusPublished: 'Google Play',
    btnGooglePlay: 'Google Play',
    btnBecomeTester: 'Join testing',
    btnPrivacy: 'Privacy',
    testersTitle: 'Become a tester',
    testersText:
        'The apps are in closed testing on Google Play. Send me a message — '
        "I'll add your email to the testers and you'll get new versions first.",
    testersCta: 'Send an email',
    servicesTitle: 'Services',
    servicesSubtitle: 'From idea to store release',
    services: [
      ServiceItem(Icons.phone_iphone_rounded, 'Mobile apps',
          'Flutter apps for Android and iOS from a single codebase — faster and cheaper.'),
      ServiceItem(Icons.palette_outlined, 'UI design',
          'Modern, friendly UI that adapts to phones, tablets and the web.'),
      ServiceItem(Icons.rocket_launch_outlined, 'Publishing',
          'Google Play and App Store: listing, policies, testing, release.'),
      ServiceItem(Icons.auto_graph_rounded, 'Support & growth',
          'Updates, new features, subscriptions and monetization after launch.'),
    ],
    stackTitle: 'Tech stack',
    aboutTitle: 'About',
    aboutSubtitle: 'Alexander Mironyuk',
    aboutText:
        'Flutter developer from Kharkiv. I design, code and publish apps for '
        'Android and iOS myself, using Clean Architecture + Bloc, with a focus '
        'on speed, clean code and friendly design.',
    statApps: 'apps',
    statPlatforms: 'Android & iOS',
    statCity: 'Kharkiv, Ukraine',
    contactTitle: 'Have an app\nidea?',
    contactText:
        'Tell me about it: what the app should do and who it is for. '
        "I'll reply and suggest the best way to build it.",
    contactCta: 'Write to me',
    contactMailSubject: 'App development',
    footerRights: 'All rights reserved.',
    testerMailSubject: 'I want to test',
    testerMailBody:
        'Hi! I would like to become a tester of {app}.\n'
        'My Google Play email: ',
  );
}
