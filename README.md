# MirPixel

Сайт-візитка студії: власні застосунки + послуги розробки на замовлення.
Фон `#0B1F1E`, акцент Tiffany `#0ABAB5`, кольорові панелі застосунків.
Шрифти Unbounded і Manrope лежать у `assets/fonts/` (ліцензія OFL).
Flutter Web + статичні сторінки політик конфіденційності.

## Запуск

```bash
flutter pub get
flutter run -d chrome
```

Усі перевірки (верстка, карусель, вікна, гра): `flutter test --platform chrome`.

Збірка як на сайті: `flutter build web --release --no-web-resources-cdn --base-href /`.

Англійська версія для клієнтів, Google і соцмереж: https://mironalikc.github.io/en/
(опис і прев'ю в `web/en/index.html`; зміни в `web/index.html` повторюй і там).

Текст сайту для пошуку й повільного інтернету лежить прямо в цих двох файлах (блок `#loader`).
Змінюєш послуги чи описи в `strings.dart` або `studio_apps.dart` — онови і його.

## Telegram у контактах

У `lib/core/utils/links.dart` вкажи `telegram = 'https://t.me/нік'` — кнопка з'явиться сама.

## Структура

```
lib/
  core/
    l10n/       app_lang.dart (UA/EN перемикач), strings.dart (тексти сайту),
                extra_strings.dart (вікно застосунку, демо, гра, конструктор, питання)
    theme/      app_colors.dart, app_theme.dart
    utils/      links.dart (пошта, GitHub, Telegram), page_lang.dart (lang сторінки, /en/, ?lang=en),
                task_parser.dart (розбір дати й часу для демо)
  data/
    studio_apps.dart   ← список застосунків: додати новий = один запис
  presentation/
    home_page.dart
    sections/   nav_bar, hero, apps, demo, services, builder, about, contact, footer
    game/       brick_game (правила), brick_view (вікно гри)
    voxel/      voxel_shapes (фігури з кубиків), voxel_stage (3D-сцена), pixel_world (блок на сторінці)
    widgets/    app_panel, phone_showcase, phone_carousel, phone_frame, app_icon, studio_logo, heading, web_link, responsive
assets/
  icons/        іконки застосунків 256×256
  shots/        справжні скриншоти, ширина 560
web/
  index.html    заставка, SEO, Open Graph
  en/index.html те саме англійською
  og.jpg, og-en.jpg  прев'ю посилань 1200×630
  robots.txt, sitemap.xml
  pocket-brain/privacy.html, slotly/…, mint-brain/…, cyber-brick/…
  slotly/index.html, en/slotly/index.html  кейс Slotly (стилі в legal/case.css)
  legal/legal.css
```

Сторінки з `web/` копіюються в білд як є, тому політики відкриваються миттєво
і їх бачать Google Play та пошукові системи.

## Посилання для Google Play Console

Сайт: https://mironalikc.github.io/ (репозиторій `MironAlikc.github.io`)

| Застосунок   | Privacy Policy URL |
|--------------|--------------------|
| Pocket Brain | https://mironalikc.github.io/pocket-brain/privacy.html |
| Slotly       | https://mironalikc.github.io/slotly/privacy.html |
| Mint Brain   | https://mironalikc.github.io/mint-brain/privacy.html |
| Cyber Brick  | https://mironalikc.github.io/cyber-brick/privacy.html |
| Lumina       | залишається https://mironalikc.github.io/lumina-legal/privacy.html |

> ⚠️ Перевір тексти політик: вони мають збігатися з тим, що ти вказав у розділі
> **Data safety** у Play Console (реклама, підписки, сповіщення тощо).

## Деплой на GitHub Pages

1. Створи **публічний** репозиторій (напр. `mirpixel`) і запуш проєкт у гілку `main`.
2. **Settings → Pages → Source: GitHub Actions.**
3. Кожен push у `main` автоматично запускає тести, збирає й публікує сайт (`.github/workflows/deploy.yml`).

Якщо назвати репозиторій `mironalikc.github.io`, сайт буде в корені:
`https://mironalikc.github.io/`.

### Свій домен (напр. mirpixel.com)

1. Створи файл `web/CNAME` з одним рядком: `mirpixel.com`.
2. У DNS домену додай записи для GitHub Pages, у Settings → Pages вкажи домен.
3. Workflow сам побачить `CNAME` і збере сайт з `--base-href /`.
4. В `index.html`, `en/index.html`, `robots.txt` і `sitemap.xml` заміни `https://mironalikc.github.io/` на новий домен.

## Коли застосунок виходить у продакшен

У `lib/data/studio_apps.dart` додай `status: AppStatus.published` — кнопка
«Хочу протестувати» зміниться на «Відкрити в Google Play» з посиланням на сторінку застосунку.
