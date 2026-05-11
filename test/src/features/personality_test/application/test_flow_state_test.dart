import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/personality_test/application/test_flow_notifier.dart';
import 'package:soulcraft/src/features/personality_test/domain/personality_type.dart';
import 'package:soulcraft/src/features/personality_test/domain/scoring.dart';

void main() {
  group('TestFlowState', () {
    test('defaults are null', () {
      const state = TestFlowState();
      expect(state.personalityType, isNull);
      expect(state.scores, isNull);
      expect(state.focusAspect, isNull);
    });

    test('copyWith updates personality type', () {
      const state = TestFlowState();
      final type = PersonalityType(
        code: 'INTJ',
        variant: 'A',
        fullCode: 'INTJ-A',
        nameEn: 'Architect',
        nameRu: 'Архитектор',
        group: 'Analysts',
        groupRu: 'Аналитики',
        descriptionRu: 'test',
      );
      final updated = state.copyWith(personalityType: type);
      expect(updated.personalityType?.code, 'INTJ');
      expect(updated.focusAspect, isNull);
    });

    test('copyWith updates focusAspect', () {
      const state = TestFlowState();
      final updated = state.copyWith(focusAspect: 'creativity');
      expect(updated.focusAspect, 'creativity');
    });

    test('copyWith preserves existing fields', () {
      final state = TestFlowState(
        focusAspect: 'health',
        scores: {
          'E': const BFDomainResult(
            score: 30,
            count: 10,
            result: 'neutral',
            facets: {},
          ),
        },
      );
      final updated = state.copyWith(focusAspect: 'focus');
      expect(updated.focusAspect, 'focus');
      expect(updated.scores, isNotNull);
      expect(updated.scores!['E']!.score, 30);
    });
  });
}
