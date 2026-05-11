# Project: Soulcraft

## Продукт

Soulcraft — мобильное приложение для саморазвития с геймификацией. Пользователь выполняет ежедневные задания (осанка, фокус, коммуникация, креативность, семья), прокачивает персонажа (XP, уровни, монеты) и формирует привычки.

Ключевые механики:
- **Персонаж** — аватар с характеристиками, прогресс через выполнение заданий
- **Задания** — ежедневные, подбираются AI на основе личности и статов
- **Верификация** — камера (MLKit pose detection), чекпоинты, таймеры
- **Trust Score** — серверная оценка честности выполнения (0–100)
- **Привычки** — долгосрочные цели с трекингом streak
- **Тест личности** — Big Five определяет тип персонажа и подборку заданий

## Стек

| Слой | Технология |
|------|-----------|
| Клиент | Flutter (Dart 3.9+), iOS + Android + Web |
| State management | Riverpod (code generation) |
| Навигация | GoRouter |
| Модели | Freezed + json_serializable |
| Backend | Firebase (Firestore, Auth, Functions, Storage, Crashlytics) |
| Cloud Functions | TypeScript, Node 20 |
| AI | Gemini API (валидация текста, подбор заданий, привычки) |
| ML | Google MLKit Pose Detection (камера) |
| Регион | `asia-south1` (Mumbai) |

## Приложения

Одно Flutter-приложение (`soulcraft`) с единым кодом для iOS, Android и Web.

Backend — Cloud Functions, деплоятся отдельно (`functions/`).

## Целевая аудитория

Русскоязычные пользователи (UI на русском). Казахстан как основной рынок.

## Firebase Project

- Project ID: `soulcraft-dev`
- Region: `asia-south1`
- Auth: Email/Password + Google Sign-In
- Custom Claims: `admin` role
