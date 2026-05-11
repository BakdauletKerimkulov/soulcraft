# Plan: Project Compliance Audit

Source: ai_specs/002-checkout-project.md
Created: 2026-05-10

## Overview

Аудит проекта Soulcraft на соответствие правилам из `ai_toolkit/guidelines/` и `ai_docs/`. Ниже — все найденные нарушения, сгруппированные по приоритету.

---

## Critical: Отсутствующие ai_docs файлы

Файлы упомянуты в `ai_toolkit/guidelines/firebase.md`, но не существуют:

- [x] `ai_docs/firestore-schema.md` — описание коллекций, полей, индексов
- [x] `ai_docs/cloud-functions.md` — описание функций, триггеров, core-модулей

---

## ~~Stage 1: Files > 300 lines (11 файлов)~~ DONE

**Goal:** Декомпозировать файлы, превышающие лимит в 300 строк.

| File | Lines |
|------|-------|
| `lib/src/features/tasks/domain/task_catalog.dart` | 435 |
| `lib/src/features/character/presentation/character_creation_screen.dart` | 400 |
| `lib/src/features/personality_test/domain/results.dart` | 378 |
| `lib/src/common_widgets/character_avatar.dart` | 373 |
| `lib/src/features/tasks/presentation/task_card.dart` | 349 |
| `lib/src/features/tasks/data/tasks_repository.dart` | 346 |
| `lib/src/features/tasks/features/camera/application/camera_session_controller.dart` | 344 |
| `lib/src/features/tasks/application/task_start_controller.dart` | 330 |
| `lib/src/features/auth/presentation/sign_in_screen.dart` | 323 |
| `lib/src/features/tasks/features/camera/presentation/camera_session_screen.dart` | 320 |
| `lib/src/features/tasks/features/session/application/task_session_service.dart` | 319 |

---

## ~~Stage 2: Hardcoded spacing (42+ instances in 27 файлах)~~ DONE

**Goal:** Заменить raw numbers на `Sizes.pX` и `gapHX`/`gapWX` константы.

Примеры:
- `skeleton_loader.dart:71` — `EdgeInsets.all(16)` → `EdgeInsets.all(Sizes.p16)`
- `admin_dashboard_screen.dart:36` — `EdgeInsets.all(48)` → `EdgeInsets.all(Sizes.p48)`
- `admin_sign_in_screen.dart:54` — `EdgeInsets.all(24)` → `EdgeInsets.all(Sizes.p24)`
- `SizedBox(height: 8)` → `gapH8`
- `SizedBox(height: 12)` → `gapH12`
- `SizedBox(height: 16)` → `gapH16`
- И 30+ аналогичных случаев

---

## Stage 3: Hardcoded Firebase region (4 файла)

**Goal:** Вынести регион в константу `kCloudFunctionsRegion`.

| File | Line |
|------|------|
| `lib/src/app_bootstrap_firebase.dart` | 25 |
| `lib/src/features/tasks/data/tasks_repository.dart` | 343 |
| `lib/src/features/habits/data/habit_repository.dart` | 57 |
| `lib/src/features/tasks/features/checkpoint/data/text_validation_repository.dart` | 51 |

**Fix:** Создать `lib/src/constants/firebase_constants.dart`:
```dart
const kCloudFunctionsRegion = 'asia-south1';
```
Заменить все `'asia-south1'` → `kCloudFunctionsRegion`.

---

## ~~Stage 4: Missing kIsWeb guards (2 файла)~~ DONE

| File | Line | Issue |
|------|------|-------|
| `lib/src/app_bootstrap_firebase.dart` | 18 | `Platform.isIOS \|\| Platform.isAndroid` без `kIsWeb` check |
| `lib/src/features/tasks/features/camera/domain/camera_image_converter.dart` | 30, 62 | `Platform.isIOS` без `kIsWeb` check |

---

## ~~Stage 5: Minor issues~~ DONE

### Empty catch blocks (4 instances) — добавить комментарии
| File | Line |
|------|------|
| `lib/src/features/auth/data/auth_repository.dart` | 50 |
| `lib/src/features/tasks/features/camera/application/camera_session_controller.dart` | 160, 334, 338 |

### .then() chains (3 instances) — конвертировать в async/await
| File | Line |
|------|------|
| `lib/src/common_widgets/achievement_toast.dart` | 77 |
| `lib/src/common_widgets/celebration_overlay.dart` | 54 |
| `lib/src/common_widgets/animated_reward_text.dart` | 139 |

### Missing .hardcoded (1 instance)
| File | Line | Text |
|------|------|------|
| `lib/src/common_widgets/achievement_toast.dart` | 114 | `'Достижение разблокировано!'` |

### Controller with keepAlive (1 instance)
| File | Line | Issue |
|------|------|-------|
| `lib/src/features/health/application/health_permission_controller.dart` | 21 | `@Riverpod(keepAlive: true)` на контроллере — должен быть auto-dispose |

---

## Passed checks (no violations)

- ✅ No `../../../` import chains
- ✅ No private widget methods (`Widget _build`)
- ✅ No `print()` calls
- ✅ No `.withOpacity()` — correctly uses `.withValues(alpha:)`
- ✅ No legacy Riverpod (`StateProvider`, `ChangeNotifierProvider`)
- ✅ No `ref.watch` in async methods
- ✅ No business logic in presentation/ layer
- ✅ No `Navigator.push` — GoRouter everywhere
- ✅ All repositories use `keepAlive: true`
- ✅ All Cloud Functions have auth checks
- ✅ Server timestamps used correctly
