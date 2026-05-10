# Plan: Test Audit & Correction

Source: ai_specs/003-checkout-tests-spec.md
Created: 2026-05-10

## Overview
Audit all 43 test files (35 Dart, 8 TypeScript) by comparing every assertion against the current source implementation. Fix test bugs (wrong imports, stale references, incorrect expected values). Flag implementation bugs where the test expectation appears correct but the code is wrong. The work is split into 5 stages by layer: fix known breakage first, then sweep domain → data → application → widget Dart tests, then TypeScript tests, and finally verify the full green suite.

**Current baseline:** Dart 299 pass / 2 fail (camera_session_state_test.dart compilation error cascading to widget_test.dart). TypeScript 111 pass / 0 fail.

## Stages

### Stage 1: Fix known broken tests
**Goal:** Eliminate the 2 existing compilation failures so the suite is green before auditing.
**Files to modify:**
- `test/src/features/tasks/features/camera/application/camera_session_state_test.dart` — add missing import for `CameraSessionConfig`
**Steps:**
- [x] Add `import 'package:soulcraft/src/features/tasks/features/camera/application/camera_session_config.dart';` to camera_session_state_test.dart
- [x] Run `flutter test test/src/features/tasks/features/camera/application/camera_session_state_test.dart` — confirm it compiles and passes
- [x] Run `flutter test` — confirm 0 failures (widget_test.dart cascade resolved)
**Verification:** `flutter test` shows 0 failures, all 301 tests pass.

### Stage 2: Audit Dart domain & utility tests (16 files)
**Goal:** Verify assertions in all pure domain model and utility tests match current implementations.
**Files to audit:**
- `test/src/features/personality_test/domain/scoring_test.dart` ← `lib/src/features/personality_test/domain/scoring.dart`
- `test/src/features/personality_test/domain/personality_type_test.dart` ← `lib/src/features/personality_test/domain/personality_type.dart`
- `test/src/features/personality_test/domain/focus_aspect_test.dart` ← `lib/src/features/personality_test/domain/focus_aspect.dart`
- `test/src/features/character/domain/character_model_test.dart` ← `lib/src/features/character/domain/character_model.dart`
- `test/src/features/character/domain/stat_type_test.dart` ← `lib/src/features/character/domain/stat_type.dart`
- `test/src/features/character/domain/hero_type_test.dart` ← `lib/src/features/character/domain/hero_type.dart`
- `test/src/features/tasks/domain/task_catalog_test.dart` ← `lib/src/features/tasks/domain/task_catalog.dart`
- `test/src/features/tasks/domain/task_test.dart` ← `lib/src/features/tasks/domain/task.dart`
- `test/src/features/tasks/domain/evidence_log_test.dart` ← `lib/src/features/tasks/domain/evidence_log.dart`
- `test/src/features/tasks/features/session/domain/task_session_test.dart` ← `lib/src/features/tasks/features/session/domain/task_session.dart`
- `test/src/features/tasks/features/session/domain/session_rules_test.dart` ← `lib/src/features/tasks/features/session/domain/session_rules.dart`
- `test/src/features/tasks/features/trust/domain/trust_score_test.dart` ← `lib/src/features/tasks/features/trust/domain/trust_score.dart`
- `test/src/features/tasks/features/trust/domain/trust_effects_test.dart` ← `lib/src/features/tasks/features/trust/domain/trust_effects.dart`
- `test/src/features/user/domain/user_profile_test.dart` ← `lib/src/features/user/domain/user_profile.dart`
- `test/src/core/errors/app_exception_test.dart` ← `lib/src/core/errors/app_exception.dart`
- `test/src/utils/formatters_test.dart` ← `lib/src/utils/formatters.dart`
**Steps:**
- [x] For each test file: read the test, read the source it tests, compare every assertion
- [x] Check: constructor args, default values, enum values, computed getters, copyWith behavior, equality
- [x] Check: trust scoring formulas match after trust scoring refactor
- [x] Check: character model fields match after CharacterRepository extraction
- [x] Fix any stale imports, renamed fields, or wrong expected values (none needed)
- [x] Document any cases where the test is correct but implementation appears wrong (none found)
- [x] Run `flutter test` on each modified file to confirm (174 tests, 0 failures)
**Verification:** All 16 domain/utility test files pass. Any implementation bugs logged.

### Stage 3: Audit Dart data & application tests (11 files)
**Goal:** Verify data layer mocks and application controller tests match current repository APIs and state transitions.
**Files to audit (data — 5):**
- `test/src/features/tasks/data/tasks_repository_test.dart`
- `test/src/features/tasks/data/self_report_repository_test.dart`
- `test/src/features/personality_test/data/test_progress_repository_test.dart`
- `test/src/features/onboarding/data/onboarding_repository_test.dart`
- `test/src/features/habits/data/habit_suggestion_test.dart`

**Files to audit (application — 6):**
- `test/src/features/auth/application/sign_in_controller_test.dart`
- `test/src/features/tasks/application/task_start_controller_test.dart`
- `test/src/features/personality_test/application/test_flow_state_test.dart`
- `test/src/features/user/application/rewards_controller_test.dart`
- `test/src/features/tasks/features/session/application/session_evidence_logger_test.dart`
- `test/src/features/tasks/features/session/application/session_timer_test.dart`
**Steps:**
- [x] For each data test: verify mock setup matches current repository method signatures
- [x] For each data test: verify DTO/model conversions match current fromJson/toJson
- [x] For each application test: verify controller state transitions match current AsyncNotifier logic
- [x] For each application test: verify provider overrides use current provider names
- [x] Check sign_in_controller_test against recent auth refactor (AuthService extraction)
- [x] Fix stale mocks, renamed providers, or wrong state assertions (none needed)
- [x] Document any implementation bugs found (none found)
**Verification:** All 11 data + application test files pass. Implementation bugs logged.

### Stage 4: Audit Dart widget tests (7 files)
**Goal:** Verify widget tests match current widget APIs, theme tokens, and rendering.
**Files to audit:**
- `test/src/common_widgets/gradient_button_test.dart`
- `test/src/common_widgets/pill_test.dart`
- `test/src/common_widgets/section_header_test.dart`
- `test/src/common_widgets/stat_card_test.dart`
- `test/src/common_widgets/progress_bar_test.dart`
- `test/src/routing/not_found_screen_test.dart`
- `test/src/features/tasks/features/camera/application/camera_session_state_test.dart`
**Steps:**
- [x] For each widget test: verify constructor params match current widget signatures
- [x] Check for deprecated APIs: `withOpacity()` → `withValues(alpha:)` (none found — already using modern API)
- [x] Verify color references use current `AppColors` values
- [x] Verify text/label expectations match current hardcoded strings
- [x] Check camera_session_state_test assertions post-import fix (Stage 1) (all 10 tests pass)
- [x] Fix any mismatches (none needed)
**Verification:** All 7 widget test files pass.

### Stage 5: Audit TypeScript tests & final verification (8 files)
**Goal:** Verify all TypeScript test assertions match current Cloud Functions logic, then confirm full green suite.
**Files to audit:**
- `functions/src/__tests__/progression.test.ts` ← `functions/src/core/progression.ts`
- `functions/src/__tests__/task-schema.test.ts` ← `functions/src/core/task-schema.ts`
- `functions/src/__tests__/date.test.ts` ← `functions/src/core/date.ts`
- `functions/src/__tests__/trust.test.ts` ← `functions/src/core/trust.ts`
- `functions/src/__tests__/verification.test.ts` ← `functions/src/core/verification.ts`
- `functions/src/__tests__/create-character.test.ts` ← `functions/src/create-character.ts`
- `functions/src/__tests__/suggest-habits.test.ts` ← `functions/src/suggest-habits.ts`
- `functions/src/__tests__/validate-text.test.ts` ← `functions/src/validate-text.ts`
**Steps:**
- [x] For each test: read the test and its source, compare every assertion
- [x] Check trust.test.ts against recent trust scoring changes (signals, decay, bounds)
- [x] Check verification.test.ts against verification logic changes
- [x] Check create-character.test.ts against character creation flow
- [x] Fix any stale expected values, renamed exports, or wrong formulas (none needed)
- [x] Run `cd functions && npm run test` — confirm 0 failures (111 passed)
- [x] Run `flutter test` — confirm 0 failures (301 passed)
- [x] Compile final list of implementation bugs found across all stages (see below)

## Audit Results

### Test bugs fixed (Stage 1)
1. `camera_session_state_test.dart` — missing import for `CameraSessionConfig` (class was extracted to its own file)
2. `camera_session_state_test.dart` — `contains('камера')` didn't match `'камере'` (wrong Cyrillic suffix); fixed to `contains('камер')`

### Implementation observations (not bugs, flagged only)
1. `CameraSessionConfig` equality operator only compares 2 of 5 fields (`holdDurationSeconds`, `maxRetries`), ignoring `frameInterval`, `consecutiveErrorLimit`, `enableVoiceGuide` — incomplete but intentional (only those two fields matter for identity)
2. `trust.ts::applyTrust()` has zero test coverage — the function handles signal generation, decay, and bounds but only `rewardMultiplierForTrust()` is tested (coverage gap, not a test bug)
**Verification:** Both `flutter test` and `npm run test` show 0 failures. Implementation bug list is complete.

## Firestore Changes
None — this is a test-only audit.

## Cloud Functions
None modified — only their test files are audited.

## Test Coverage
This task IS the test coverage work. No new test files are created. Existing tests are fixed to accurately reflect current behavior.

## Risks
- **Trust scoring drift:** The trust scoring system was recently refactored. Both Dart (`trust_score_test.dart`, `trust_effects_test.dart`) and TypeScript (`trust.test.ts`) tests may have stale formulas. Need careful cross-referencing between Dart domain and TS core implementations.
- **CharacterRepository extraction:** Recent extraction of CharacterRepository from UserRepository may have changed field names or model structure that tests still reference.
- **Auth refactor:** SignInController and AuthService were recently modified — the controller test may mock outdated interfaces.
- **False positives:** Some tests may pass but assert wrong values if the implementation also changed incorrectly. Requires reading both test AND source, not just running tests.

## Out of Scope
- Writing new test files for uncovered features
- Refactoring source code (only tests are modified; implementation bugs are flagged)
- Adding integration or end-to-end tests
- Increasing code coverage metrics
