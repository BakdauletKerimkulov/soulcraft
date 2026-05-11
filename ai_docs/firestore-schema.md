# Firestore Schema — Soulcraft

Project ID: `soulcraft-dev` | Region: `asia-south1`

---

## /users/{userId}

User account and character data.

| Field | Type | Server-auth | Notes |
|-------|------|:-----------:|-------|
| `uid` | string | | Firebase Auth UID |
| `email` | string | | |
| `displayName` | string? | | |
| `photoUrl` | string? | | |
| `testPassed` | boolean | | Personality test completed |
| `timezone` | string | | IANA (e.g. `Asia/Almaty`) |
| `clanId` | string? | | |
| `memberSince` | timestamp | yes | Set on character creation |
| `createdAt` | timestamp | | |
| `settings` | object | | `dailyNotifications`, `clanNotifications`, `achievementNotifications` |

### character (nested object, null until onboarding)

| Field | Type | Server-auth | Notes |
|-------|------|:-----------:|-------|
| `name` | string | | 1–32 chars |
| `gender` | string | | `male` / `female` |
| `heroType` | string | | `warrior`, `strategist`, `healer`, `explorer`, `scholar` |
| `skinTone` | string | | `light`, `tan`, `brown`, `dark` |
| `level` | number | yes | Starts at 1 |
| `exp` | number | yes | Current XP in level |
| `coins` | number | yes | |
| `premiumCoins` | number | yes | |
| `isPremium` | boolean | yes | |
| `equippedSkin` | string? | | |
| `stats` | object | yes | `focus`, `communication`, `creativity`, `physical`, `family` (5–50 each) |
| `personalityCode` | string? | | MBTI code (e.g. `INTJ`) |
| `traitPercentages` | object? | | Big Five: `O`, `C`, `E`, `A`, `N` |
| `focusAspect` | string | | User's chosen focus area |

### trustScore (nested object)

| Field | Type | Notes |
|-------|------|-------|
| `score` | number | 0.0–1.0 |
| `totalCompleted` | number | |
| `flagCount` | number | |
| `lastUpdated` | timestamp | |
| `recentSignals` | array | Last 50 trust events: `{ type, delta, timestamp, taskId, reason }` |

**Rules:** Owner read/update (except server-auth fields). Admin read. No delete.

---

## /users/{userId}/inventory/{itemId}

Purchased shop items.

| Field | Type | Server-auth | Notes |
|-------|------|:-----------:|-------|
| `itemId` | string | yes | Ref to shopCatalog |
| `purchasedAt` | timestamp | yes | |
| `equipped` | boolean | | Client can toggle only this |

**Rules:** Created by Cloud Functions only. Client can update `equipped` only.

---

## /users/{userId}/taskProgress/{date_taskId}

Daily task completion records. Document ID: `{date}_{taskId}`.

| Field | Type | Server-auth | Notes |
|-------|------|:-----------:|-------|
| `taskId` | string | | |
| `date` | string | | `yyyy-MM-dd` |
| `completed` | boolean | yes | |
| `completedAt` | timestamp | yes | |
| `confidenceScore` | number | yes | 0.0–1.0 |
| `checkpointAnswers` | map | | Client writes on create |
| `sessionId` | string? | | Links to sessions |

**Index:** `taskId` ASC, `completed` ASC, `completedAt` DESC

---

## /users/{userId}/dailyTasks/{date}

Server-generated daily task assignments. Client read-only.

| Field | Type | Notes |
|-------|------|-------|
| `uid` | string | |
| `date` | string | `yyyy-MM-dd` |
| `timezone` | string | |
| `tasks` | array | Objects: `{ taskId, title, description, category, icon, rewardCoins, rewardExp, status }` |
| `generatedAt` | timestamp | |
| `source` | string | `ai` or `fallback` |

Task `status`: `pending` → `completed` / `expired`

---

## /users/{userId}/habits/{taskId}

Active habits with streak tracking.

| Field | Type | Notes |
|-------|------|-------|
| `taskId` | string | Same as task catalog ID |
| `title` | string | |
| `icon` | string | |
| `category` | string | |
| `status` | string | `active` / `completed` |
| `currentStreak` | number | |
| `bestStreak` | number | |
| `target` | number | Target days (e.g. 21) |
| `completedDays` | number | |
| `lastDoneDate` | string | `yyyy-MM-dd` |
| `createdAt` | timestamp | |

**Server-authoritative:** Created by `activateHabit`, updated by `completeTask`.

---

## /users/{userId}/sessions/{sessionId}

Immutable session audit logs.

| Field | Type | Server-auth | Notes |
|-------|------|:-----------:|-------|
| `sessionId` | string | | |
| `taskId` | string | | |
| `date` | string | | |
| `createdAt` | timestamp | | |
| `sessionDurationSeconds` | number | | |
| `backgroundExits` | number | | |
| `success` | boolean | yes | |
| `confidenceScore` | number | yes | 0.0–1.0 |
| `userTrustScore` | number | yes | |
| `flags` | object | yes | `tooFast`, `duplicateAnswer`, `manyBackgroundExits`, `passedAllCheckpoints`, `lowCameraConfidence` |
| `trustDelta` | number | yes | |
| `checkpointAnswers` | map | | Copy from taskProgress |
| `events` | array | | `{ type, timestamp, metadata }` |

**Rules:** Immutable — no updates, no deletes.

---

## /users/{userId}/validationLogs/{logId}

AI validation audit trail. Admin-only read.

| Field | Type | Notes |
|-------|------|-------|
| `taskId` | string | |
| `checkpointId` | string | |
| `textLength` | number | |
| `phase` | string | `cache_hit`, `followup_generated`, `followup_final`, `single` |
| `valid` | boolean | |
| `feedback` | string | |
| `followUpQuestion` | string? | |
| `cacheKey` | string | |
| `timestamp` | timestamp | |

---

## /tasks/{taskId}

Master task catalog. Authenticated read, admin write.

| Field | Type | Notes |
|-------|------|-------|
| `id` | string | |
| `title` | string | |
| `description` | string | |
| `icon` | string | |
| `category` | string | `focus`, `communication`, `creativity`, `health`, `family` |
| `frequency` | string | `daily`, `weekly`, `epic`, `habit` |
| `habitTarget` | number? | For habit-frequency tasks |
| `rewardCoins` | number | |
| `rewardExp` | number | |
| `verificationType` | string | `passive`, `camera`, `interaction`, `hybrid` |
| `verificationLevel` | string | `basic`, `enhanced`, `strict` |
| `durationSeconds` | number? | |
| `maxBgExits` | number? | |
| `maxBgSeconds` | number? | |
| `checkpoints` | array | `{ id, type, atProgress, prompt }` — type: `tap`, `breathe`, `question`, `text`, `photo` |
| `selfReportPrompt` | string? | |
| `selfReportCooldown` | number? | Seconds between taps |
| `selfReportTarget` | number? | |
| `selfReportTrustWeight` | number? | 0.0–1.0 |
| `holdDuration` | number? | Camera hold seconds |
| `maxRetries` | number? | |
| `useFrontCamera` | boolean? | |
| `trackAppFocus` | boolean? | |
| `requiresMedia` | boolean? | |
| `includesCamera` | boolean? | For hybrid tasks |
| `sensorConfig` | object? | `{ metric, target, checkIntervalMinutes }` |
| `aiConfig` | object? | `{ systemPrompt, minTextLength, expectedItemCount?, askFollowUp? }` |

---

## /taskCatalog/index

Denormalized hot-path cache. Server-only.

| Field | Type | Notes |
|-------|------|-------|
| `version` | number | |
| `updatedAt` | timestamp | |
| `tasks` | array | All TaskDoc objects |

---

## /shopCatalog/{itemId}

Shop items. Authenticated read, admin write.

| Field | Type | Notes |
|-------|------|-------|
| `id` | string | |
| `name` | string | |
| `icon` | string | |
| `price` | number | |
| `currency` | string | `coins` / `premium` |
| `rarity` | string | `common`, `rare`, etc. |
| `type` | string | e.g. `skin`, `effect` |
| `description` | string? | |

---

## /channels/{channelId}

Chat channels. Authenticated read.

### /channels/{channelId}/messages/{msgId}

| Field | Type | Notes |
|-------|------|-------|
| `userId` | string | Must match auth UID |
| `text` | string | 1–1000 chars |
| `userName` | string | |
| `userAvatar` | string | |
| `type` | string | Default `text` |
| `createdAt` | timestamp | |

**Rules:** Authenticated create (own userId only). No updates/deletes.

---

## /validationCache/{cacheKey}

AI validation result cache. Admin SDK only — no client access.

| Field | Type | Notes |
|-------|------|-------|
| `valid` | boolean | |
| `feedback` | string | |
| `requiresFollowUp` | boolean? | |
| `followUpQuestion` | string? | |
| `taskId` | string | |
| `checkpointId` | string | |
| `promptHash` | string | 12-char hash of system prompt |
| `createdAt` | timestamp | |
| `expiresAt` | timestamp | 24h TTL |

Cache key: SHA-256 of `(taskId, checkpointId, text, previousAnswer, promptHash)`
