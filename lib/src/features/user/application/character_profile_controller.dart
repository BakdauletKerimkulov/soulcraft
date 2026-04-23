import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth/application/auth_providers.dart';
import '../../character/domain/gender.dart';
import '../data/user_repository.dart';
import 'user_doc_sync_service.dart';

part 'character_profile_controller.g.dart';

/// Controller for character profile mutations:
/// appearance, name, skin, premium.
@riverpod
class CharacterProfileController extends _$CharacterProfileController {
  @override
  FutureOr<void> build() {}

  Future<void> updateAppearance({
    required String genderStr,
    required String skinTone,
    String? equippedSkin,
  }) async {
    final c = ref.read(userDocProvider).valueOrNull?.character;
    if (c == null) return;
    final gender = genderStr == 'female' ? Gender.female : Gender.male;
    final uid = ref.read(authRepositoryProvider).currentUser!.uid;
    await ref.read(userRepositoryProvider).saveCharacter(
      c.copyWith(
        gender: gender,
        skinTone: skinTone,
        equippedSkin: equippedSkin ?? c.equippedSkin,
      ),
      uid,
    );
  }

  Future<void> rename(String name) async {
    final c = ref.read(userDocProvider).valueOrNull?.character;
    if (c == null || name.trim().isEmpty) return;
    final uid = ref.read(authRepositoryProvider).currentUser!.uid;
    await ref.read(userRepositoryProvider).saveCharacter(
      c.copyWith(name: name.trim()),
      uid,
    );
  }

  Future<void> subscribePremium() async {
    final c = ref.read(userDocProvider).valueOrNull?.character;
    if (c == null) return;
    final uid = ref.read(authRepositoryProvider).currentUser!.uid;
    await ref.read(userRepositoryProvider).saveCharacter(
      c.copyWith(isPremium: true, premiumCoins: c.premiumCoins + 500),
      uid,
    );
  }
}
