# Cloud Functions — Soulcraft

Runtime: Node 20 | Region: `asia-south1` | Secrets: `GEMINI_API_KEY`

---

## Callable Functions

### completeTask

Основная функция завершения задания. Атомарная транзакция.

**Input:** `{ taskId, date, checkpointAnswers, sessionDurationSeconds, backgroundExits, sessionId?, events?, cameraConfidence? }`

**Output:** `{ earnedCoins, earnedExp, newLevel, newExp, newCoins, newStats, confidence, trustDelta, trustMultiplier, rewardMultiplier, levelUp, statBoosted, sessionId }`

**Flow:**
1. Load task from cached catalog
2. AI Gate — if `aiConfig` exists, check `validationCache` for passing answer
3. `verifySession()` — compute flags and confidence
4. `applyRewards()` — coins/exp × confidence × trustMultiplier
5. `applyTrust()` — update trustScore based on flags
6. Transaction: write taskProgress, dailyTasks status, user character, trustScore, session log, habit streak

**Core:** verification, progression, trust, task-catalog

---

### generateDailyTasks

Генерация ежедневных заданий для пользователя.

**Input:** `{ timezone?, date? }`
**Output:** `{ date, tasks[], cached, source? }`
**Secrets:** GEMINI_API_KEY

**Flow:**
1. Validate date (±1 day from today in timezone)
2. Idempotency check — return cached if exists
3. Load user profile (personality, stats, focusAspect)
4. AI selection via Gemini (fallback to local scoring)
5. Write `/users/{uid}/dailyTasks/{date}`

**Core:** task-catalog, task-selection, date, gemini

---

### validateText

AI-валидация текстовых ответов (Gemini).

**Input:** `{ taskId, checkpointId, text, previousQuestion?, previousAnswer? }`
**Output:** `{ valid, feedback, requiresFollowUp?, followUpQuestion? }`
**Secrets:** GEMINI_API_KEY

**Flow:**
1. Load task → extract `aiConfig`
2. Cache lookup (`validationCache/{sha256}`, 24h TTL)
3. Two-phase if `askFollowUp`: generate question → validate final answer
4. Log to `validationLogs`
5. Graceful failure: on parse error → `{ valid: true }`

**Core:** gemini

---

### createCharacter

Создание персонажа при онбординге.

**Input:** `{ name, gender, skinTone, personalityCode?, traitPercentages?, focusAspect? }`
**Output:** `{ success: true }`

**Flow:** Validate → derive heroType from personality → compute initial stats → write character to user doc

---

### suggestHabits

Рекомендация привычек на основе профиля.

**Input:** none (reads user profile)
**Output:** `{ habits[] }` — top 4 habit tasks scored by focusAspect, weakest stat, variety

**Core:** task-catalog

---

### activateHabit

Активация привычки (макс 2 активные).

**Input:** `{ taskId, title, icon?, category, habitTarget }`
**Output:** `{ success: true }`

**Errors:** `resource-exhausted` (>2 active), `already-exists`, `not-found`

---

### createTask (admin)

Создание задания в каталоге.

**Input:** TaskDoc object
**Output:** `{ id }`

Triggers `onTaskWritten` → rebuilds catalog cache.

---

### rebuildTaskCatalog (admin)

Ручная перестройка `/taskCatalog/index`.

**Output:** `{ count }`

---

### grantAdmin (admin)

Установка/снятие admin claim.

**Input:** `{ uid, admin: boolean }`

---

### deleteAccount

Удаление аккаунта: recursive delete `/users/{uid}/*` + Auth user.

---

## Triggers

### onUserCreate

**Type:** `beforeUserCreated` (Auth blocking)
**Region:** `us-central1` (Firebase requirement)

Creates `/users/{uid}` with `{ uid, testPassed: false }`.

### onTaskWritten

**Type:** `onDocumentWritten("tasks/{taskId}")`

Rebuilds `/taskCatalog/index` — scans all `/tasks/*`, writes denormalized array.

---

## Scheduled

### scheduledGenerateTasks

**Cron:** `0 23 * * *` (23:00 UTC)

Batch generates tomorrow's tasks for all users with characters.

### scheduledExpireTasks

**Cron:** `0 2 * * *` (02:00 UTC)

Marks yesterday's pending tasks as `expired`.

---

## Core Modules (`functions/src/core/`)

| Module | Exports | Pure | Description |
|--------|---------|:----:|-------------|
| `verification.ts` | `verifySession()` | yes | Session flags + confidence scoring |
| `progression.ts` | `applyRewards()`, `computeLevel()`, `xpForLevel()` | yes | XP/level/stat boost calculation |
| `trust.ts` | `applyTrust()`, `rewardMultiplierForTrust()` | yes | Trust score 0–1.0, keeps last 50 signals |
| `task-catalog.ts` | `loadCatalog()`, `invalidateCatalogCache()` | no | 5-min in-memory cache of task definitions |
| `task-schema.ts` | `TaskDoc`, `validateTaskDoc()` | yes | Task document interface + validation |
| `task-selection.ts` | `selectTasks()` | no | AI + fallback daily task assignment |
| `date.ts` | `dateStringInTimezone()`, `validateRequestedDate()` | yes | Timezone-aware date helpers |
| `gemini.ts` | `getGeminiModel()` | no | Gemini 2.0 Flash client (env: GEMINI_API_KEY) |
