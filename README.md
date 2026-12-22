# Stone Lab (Ritualo)

Vue 3 + Vite фронтенд интернет-магазина.

## Структура
- `vue/` — фронтенд (Vue 3, Vite, vue-router)
- `server/` — локальный Express-бэкенд (для разработки, на GitHub Pages не деплоится)
- `database/` — SQL-схемы

## Локальный запуск фронтенда
```bash
cd vue
npm install
npm run dev
```
Откроется на `http://localhost:5173` (по умолчанию Vite).

## Сборка
```bash
cd vue
npm run build
npm run preview
```

## Деплой на GitHub Pages
Деплой настроен автоматически через GitHub Actions (`.github/workflows/deploy.yml`).

Что нужно сделать один раз в настройках репозитория GitHub:
1. Открыть **Settings → Pages**.
2. В разделе **Build and deployment → Source** выбрать **GitHub Actions**.
3. Запушить изменения в ветку `main` (или запустить workflow вручную во вкладке **Actions**).

После этого сайт будет доступен по адресу:
`https://skxawng21.github.io/Ritualo/`

### Почему это нужно для Vue
`npm run dev` запускает локальный dev-сервер — он не существует на GitHub Pages.
GitHub Pages может отдавать только статические файлы, поэтому проект собирается (`vite build`) в папку `dist`,
а workflow публикует содержимое `dist`.

### Важные детали настройки
- `vue/vite.config.js`: задан `base: '/Ritualo/'` для сборки под GitHub Pages (чтобы пути к JS/CSS/картинкам были правильными).
- `vue/src/router/inedx.js`: роутер использует `import.meta.env.BASE_URL` (корректная база для GitHub Pages).
- `vue/public/404.html` + скрипт в `vue/index.html`: обход ограничения GitHub Pages для SPA-маршрутов
  (при прямом открытии `/cart`, `/login` и т.д. страница не будет отдавать 404).

## Примечание про бэкенд
Текущий фронтенд использует статические данные в компонентах. Папка `server/` — отдельный локальный API
(`http://localhost:3000`), он не публикуется на GitHub Pages. Для реального продакшена API нужно размещать
на отдельном хостинге (Render/Railway/VPS и т.п.) и указывать его URL в конфигурации фронтенда.
