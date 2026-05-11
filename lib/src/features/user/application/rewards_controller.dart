import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth/application/auth_providers.dart';
import '../../character/domain/character_model.dart';
import '../../tasks/domain/task_category.dart';
import '../data/user_repository.dart';
import 'user_doc_sync_service.dart';

part 'rewards_controller.g.dart';

/// Controller for economy & progression: coins, exp, stats.
@riverpod
class RewardsController extends _$RewardsController {
  @override
  FutureOr<void> build() {}

  Future<void> addCoinsAndExp(int coins, int exp) async {
    final c = ref.read(userDocProvider).valueOrNull?.character;
    if (c == null) return;
    var updated = c.copyWith(coins: c.coins + coins);
    updated = addExp(updated, exp);
    await _save(updated);
  }

  Future<void> bumpStat(TaskCategory category, int n) async {
    final c = ref.read(userDocProvider).valueOrNull?.character;
    if (c == null) return;
    await _save(c.copyWith(stats: computeStatBump(c.stats, category, n)));
  }

  Future<void> _save(Character updated) async {
    final uid = ref.read(authRepositoryProvider).currentUser!.uid;
    await ref.read(userRepositoryProvider).saveCharacter(updated, uid);
  }

  // ── Helpers ──

  /// @internal Exported for testing.
  static Character addExp(Character c, int n) {
    var exp = c.exp + n;
    var level = c.level;
    while (exp >= level * 100) {
      exp -= level * 100;
      level += 1;
    }
    return c.copyWith(exp: exp, level: level);
  }

  /// @internal Exported for testing.
  static Stats computeStatBump(Stats s, TaskCategory cat, int n) {
    return switch (cat) {
      TaskCategory.focus => s.copyWith(focus: (s.focus + n).clamp(0, 100)),
      TaskCategory.communication => s.copyWith(
        communication: (s.communication + n).clamp(0, 100),
      ),
      TaskCategory.creativity => s.copyWith(
        creativity: (s.creativity + n).clamp(0, 100),
      ),
      TaskCategory.health => s.copyWith(
        physical: (s.physical + n).clamp(0, 100),
      ),
      TaskCategory.family => s.copyWith(family: (s.family + n).clamp(0, 100)),
    };
  }
}
