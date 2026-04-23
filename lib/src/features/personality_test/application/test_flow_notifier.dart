import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/bigfive.dart';

part 'test_flow_notifier.g.dart';

/// In-memory state for the personality test flow — holds test results + focus
/// selection between screens until character creation commits them to Firestore.
class TestFlowState {
  final PersonalityType? personalityType;
  final Map<String, BFDomainResult>? scores;
  final String? focusAspect;

  const TestFlowState({
    this.personalityType,
    this.scores,
    this.focusAspect,
  });

  TestFlowState copyWith({
    PersonalityType? personalityType,
    Map<String, BFDomainResult>? scores,
    String? focusAspect,
  }) {
    return TestFlowState(
      personalityType: personalityType ?? this.personalityType,
      scores: scores ?? this.scores,
      focusAspect: focusAspect ?? this.focusAspect,
    );
  }
}

@Riverpod(keepAlive: true)
class TestFlow extends _$TestFlow {
  @override
  TestFlowState build() => const TestFlowState();

  void setPersonality(
    PersonalityType type,
    Map<String, BFDomainResult> scores,
  ) {
    state = state.copyWith(personalityType: type, scores: scores);
  }

  void setFocusAspect(String focusAspect) {
    state = state.copyWith(focusAspect: focusAspect);
  }

  void reset() => state = const TestFlowState();
}
