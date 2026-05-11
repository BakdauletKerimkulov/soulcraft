import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:soulcraft/src/features/personality_test/data/test_progress_repository.dart';

void main() {
  group('TestProgressRepository', () {
    late TestProgressRepository repo;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      repo = TestProgressRepository(prefs);
    });

    test('loadAnswers returns empty map initially', () {
      expect(repo.loadAnswers(), isEmpty);
    });

    test('saveAnswers persists data', () async {
      final answers = {'q1': 3, 'q2': 5, 'q3': 1};
      await repo.saveAnswers(answers);
      expect(repo.loadAnswers(), answers);
    });

    test('clear removes saved data', () async {
      await repo.saveAnswers({'q1': 3});
      await repo.clear();
      expect(repo.loadAnswers(), isEmpty);
    });

    test('loadAnswers handles corrupted data', () async {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('test_progress_v1', 'not json');
      expect(repo.loadAnswers(), isEmpty);
    });

    test('save and load preserves all entries', () async {
      final answers = {
        for (var i = 0; i < 50; i++) 'q$i': i % 5 + 1,
      };
      await repo.saveAnswers(answers);
      final loaded = repo.loadAnswers();
      expect(loaded.length, 50);
      expect(loaded['q0'], 1);
      expect(loaded['q49'], 5);
    });
  });
}
