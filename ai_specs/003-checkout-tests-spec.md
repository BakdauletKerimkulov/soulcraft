# Spec: Test Audit & Correction

Created: 2026-05-10
Status: draft

## Goal
Audit all 43 existing test files (34 Dart, 9 TypeScript) for correctness — verify that test assertions match actual feature behavior, flag outdated or broken tests, and fix errors. Where a test expectation is correct but the implementation is wrong, flag the implementation bug.

## Background
The project has accumulated 43 test files across Flutter (Dart) and Cloud Functions (TypeScript). After multiple refactors (CharacterRepository extraction, router rewrite, trust scoring changes), some tests may have drifted from actual behavior. The goal is a full audit: every assertion must reflect the true intended behavior of the feature it tests.

## User Flow
This is a developer-facing task — no end-user flow. The workflow is:
1. Run all tests, collect pass/fail results
2. For each test file, compare assertions against the current source code
3. Classify each issue found (test bug vs implementation bug)
4. Fix test bugs; flag implementation bugs for separate resolution
5. Re-run all tests to confirm green suite

## Requirements
### Must Have
- [ ] Run `flutter test` and `npm run test` (in functions/), document initial pass/fail state
- [ ] Audit all 34 Dart test files — verify each assertion matches current implementation
- [ ] Audit all 9 TypeScript test files — verify each assertion matches current implementation
- [ ] Fix tests that assert wrong values (test logic bugs)
- [ ] Fix tests that reference renamed/moved classes, methods, or fields
- [ ] Flag cases where the test expectation appears correct but the implementation is wrong (create a list of implementation bugs)
- [ ] All tests pass after fixes (`flutter test` + `npm run test` green)

### Dart test files to audit (34)
#### Domain (18)
- [ ] `test/src/features/personality_test/domain/scoring_test.dart`
- [ ] `test/src/features/personality_test/domain/personality_type_test.dart`
- [ ] `test/src/features/personality_test/domain/focus_aspect_test.dart`
- [ ] `test/src/features/character/domain/character_model_test.dart`
- [ ] `test/src/features/character/domain/stat_type_test.dart`
- [ ] `test/src/features/character/domain/hero_type_test.dart`
- [ ] `test/src/features/tasks/domain/task_catalog_test.dart`
- [ ] `test/src/features/tasks/domain/task_test.dart`
- [ ] `test/src/features/tasks/domain/evidence_log_test.dart`
- [ ] `test/src/features/tasks/features/session/domain/task_session_test.dart`
- [ ] `test/src/features/tasks/features/session/domain/session_rules_test.dart`
- [ ] `test/src/features/tasks/features/trust/domain/trust_score_test.dart`
- [ ] `test/src/features/tasks/features/trust/domain/trust_effects_test.dart`
- [ ] `test/src/features/user/domain/user_profile_test.dart`
- [ ] `test/src/core/errors/app_exception_test.dart`
- [ ] `test/src/utils/formatters_test.dart`

#### Data (5)
- [ ] `test/src/features/tasks/data/tasks_repository_test.dart`
- [ ] `test/src/features/tasks/data/self_report_repository_test.dart`
- [ ] `test/src/features/personality_test/data/test_progress_repository_test.dart`
- [ ] `test/src/features/onboarding/data/onboarding_repository_test.dart`
- [ ] `test/src/features/habits/data/habit_suggestion_test.dart`

#### Application (6)
- [ ] `test/src/features/auth/application/sign_in_controller_test.dart`
- [ ] `test/src/features/tasks/application/task_start_controller_test.dart`
- [ ] `test/src/features/personality_test/application/test_flow_state_test.dart`
- [ ] `test/src/features/user/application/rewards_controller_test.dart`
- [ ] `test/src/features/tasks/features/session/application/session_evidence_logger_test.dart`
- [ ] `test/src/features/tasks/features/session/application/session_timer_test.dart`

#### Widget (7)
- [ ] `test/src/common_widgets/gradient_button_test.dart`
- [ ] `test/src/common_widgets/pill_test.dart`
- [ ] `test/src/common_widgets/section_header_test.dart`
- [ ] `test/src/common_widgets/stat_card_test.dart`
- [ ] `test/src/common_widgets/progress_bar_test.dart`
- [ ] `test/src/routing/not_found_screen_test.dart`
- [ ] `test/src/features/tasks/features/camera/application/camera_session_state_test.dart`

### TypeScript test files to audit (9)
- [ ] `functions/src/__tests__/progression.test.ts`
- [ ] `functions/src/__tests__/task-schema.test.ts`
- [ ] `functions/src/__tests__/date.test.ts`
- [ ] `functions/src/__tests__/trust.test.ts`
- [ ] `functions/src/__tests__/verification.test.ts`
- [ ] `functions/src/__tests__/create-character.test.ts`
- [ ] `functions/src/__tests__/suggest-habits.test.ts`
- [ ] `functions/src/__tests__/validate-text.test.ts`

### Nice to Have
- [ ] Add missing `group()` wrappers where tests are flat
- [ ] Improve test descriptions that don't clearly state expected behavior

## Technical Constraints
- Dart tests: `flutter test` with `flutter_test` + `mockito`
- TypeScript tests: Jest 30.3 with `ts-jest` preset, run via `cd functions && npm run test`
- Do NOT add new test files — only audit and fix existing ones
- Do NOT refactor source code to make tests pass — if the implementation is wrong, flag it
- Follow existing test conventions (group/test structure, helper functions, mock patterns)

## Edge Cases
- Test references a class/method that was renamed during refactor — fix the import/reference
- Test asserts a value that was correct before but changed due to formula update — verify which is correct (test or code), flag accordingly
- Test uses deprecated Flutter/Dart API (`withOpacity` → `withValues(alpha:)`) — update to current API
- Test file compiles but tests are skipped or commented out — re-enable or document why skipped

## Out of Scope
- Writing new test files for uncovered features
- Refactoring source code (only tests are modified; implementation bugs are flagged)
- Adding integration or end-to-end tests
- Increasing code coverage metrics

## Definition of Done
- [ ] All 43 test files audited against their source implementations
- [ ] All test bugs fixed
- [ ] Implementation bugs documented as a list (file + description)
- [ ] `flutter test` passes (0 failures)
- [ ] `npm run test` passes in functions/ (0 failures)
