# Miron Studio

Сайт-візитка студії: власні застосунки + послуги розробки на замовлення.
Темний стиль (фон `#0B1F1E`, неон Tiffany `#0ABAB5`), заголовки шрифтом Unbounded.
Flutter Web + статичні сторінки політик конфіденційності.

## Запуск

```bash
flutter pub get
flutter run -d chrome
```

## Структура

```
lib/
  core/
    l10n/       app_lang.dart (UA/EN перемикач), strings.dart (усі тексти)
    theme/      app_colors.dart, app_theme.dart
    utils/      links.dart (пошта, GitHub, відкриття посилань)
  data/
    studio_apps.dart   ← список застосунків: додати новий = один запис
  presentation/
    home_page.dart
    sections/   nav_bar, hero, apps, testers, services, about, contact, footer
    widgets/    app_card, app_icon, studio_logo, section_header, responsive
assets/icons/   іконки застосунків (зараз вирізані зі скріншота, заміни на оригінали 512×512)
web/
  index.html    заставка, SEO-текст у <noscript>, Open Graph
  pocket-brain/privacy.html, slotly/…, mint-brain/…, cyber-brick/…
  legal/legal.css
```

Сторінки з `web/` копіюються в білд як є, тому політики відкриваються миттєво
і їх бачать Google Play та пошукові системи.

## Посилання для Google Play Console

Після деплою (приклад для репозиторію `miron-studio`):

| Застосунок   | Privacy Policy URL |
|--------------|--------------------|
| Pocket Brain | https://mironalikc.github.io/miron-studio/pocket-brain/privacy.html |
| Slotly       | https://mironalikc.github.io/miron-studio/slotly/privacy.html |
| Mint Brain   | https://mironalikc.github.io/miron-studio/mint-brain/privacy.html |
| Cyber Brick  | https://mironalikc.github.io/miron-studio/cyber-brick/privacy.html |
| Lumina       | залишається https://mironalikc.github.io/lumina-legal/privacy.html |

> ⚠️ Перевір тексти політик: вони мають збігатися з тим, що ти вказав у розділі
> **Data safety** у Play Console (реклама, підписки, сповіщення тощо).

## Деплой на GitHub Pages

1. Створи **публічний** репозиторій (напр. `miron-studio`) і запуш проєкт у гілку `main`.
2. **Settings → Pages → Source: GitHub Actions.**
3. Кожен push у `main` автоматично збирає й публікує сайт (`.github/workflows/deploy.yml`).

Якщо назвати репозиторій `mironalikc.github.io`, сайт буде в корені:
`https://mironalikc.github.io/`.

### Свій домен (напр. miron.studio)

1. Створи файл `web/CNAME` з одним рядком: `miron.studio`.
2. У DNS домену додай записи для GitHub Pages, у Settings → Pages вкажи домен.
3. Workflow сам побачить `CNAME` і збере сайт з `--base-href /`.
4. В `index.html` заміни `og:image` на повний URL (`https://miron.studio/icons/Icon-512.png`).

## Коли застосунок виходить у продакшен

У `lib/data/studio_apps.dart` додай `status: AppStatus.published` — кнопка
«Хочу протестувати» зміниться на «Google Play» з посиланням на сторінку застосунку.
