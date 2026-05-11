# Initial Requirements — [Project Name]

## 1. Product Overview
Одно-два предложения: что это, для кого, какую проблему решает.
Агенту нужно понимать контекст, чтобы принимать решения
в неоднозначных ситуациях.

## 2. User Roles
Перечисление ролей с кратким описанием возможностей.
Это напрямую влияет на Firestore security rules,
навигацию, и UI.

## 3. Functional Requirements

### 3.1 Auth
- Какие методы входа (email, phone, Google, Apple)
- Верификация (email confirmation, phone OTP)
- Что происходит при первом входе (онбординг флоу)
- Удаление аккаунта (обязательно для App Store)

### 3.2 Core Features
Поfичерно, каждая — отдельный подраздел.
Для каждой фичи:
- Что пользователь может делать (user stories или просто список)
- Бизнес-правила и ограничения
- Связи с другими фичами

### 3.3 Notifications
- Какие события триггерят пуши
- In-app уведомления
- Каналы (FCM topics, user-targeted)

### 3.4 Payments (если есть)
- Платёжные системы
- Модель монетизации
- Что происходит при неуспешной оплате

### 3.5 Admin / Moderation (если есть)
- Что может модератор
- Через что (отдельный UI, Firebase Console, ...)

## 4. Non-Functional Requirements

### 4.1 Performance
- Максимальное время холодного старта
- Максимальный отклик UI-действий
- Лимиты на Firestore reads/writes в рамках бюджета
- Оффлайн-режим: что должно работать без сети

### 4.2 Security
- Firestore rules: принцип (deny by default, minimal access)
- Данные которые НИКОГДА не хранятся на клиенте
- Rate limiting на Cloud Functions
- Валидация на сервере (что именно)

### 4.3 Scalability
- Ожидаемая нагрузка (DAU, пиковые)
- Firestore-ограничения которые нужно учитывать
  (1 write/sec на документ, fan-out patterns)
- Sharding-стратегии если нужны

### 4.4 Localization
- Языки
- RTL если нужен
- Формат дат, валют, чисел

### 4.5 Platform & Device
- Минимальная iOS/Android версия
- Таблетки/складные — поддерживаем или нет
- Web — нужен или нет

### 4.6 Accessibility
- Minimum: Semantics для screen readers
- Контрастность, размеры тапов (48x48)

### 4.7 Analytics & Observability
- Какие события трекаем
- Crashlytics / Performance Monitoring
- Ключевые метрики продукта

## 5. Constraints & Boundaries
- Чего приложение НЕ делает (explicit scope out)
- Технические ограничения (Firebase бесплатный план, регион, ...)
- Регуляторные (GDPR, локальные законы, ...)

## 6. Glossary
Термины специфичные для домена. Агент будет использовать
их в нейминге классов, коллекций, переменных.