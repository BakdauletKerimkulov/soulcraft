import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/errors/firebase_error_mapper.dart';
import '../../../core/firebase/firebase_providers.dart';
import '../../../core/logging/app_logger.dart';

part 'character_repository.g.dart';

/// Operations on the user's character via Cloud Functions.
///
/// Character is created server-side; direct Firestore writes are
/// blocked by security rules.
class CharacterRepository {
  CharacterRepository({
    required FirebaseFunctions functions,
    required FirebaseErrorMapper errorMapper,
  })  : _functions = functions,
        _errorMapper = errorMapper;

  final FirebaseFunctions _functions;
  final FirebaseErrorMapper _errorMapper;
  final _log = AppLogger('CharacterRepository');

  /// Creates a character via `createCharacter` CF.
  ///
  /// Server derives heroType, stats, coins; client never sends those.
  Future<void> createCharacter({
    required String name,
    required String gender,
    required String skinTone,
    String? personalityCode,
    Map<String, double>? traitPercentages,
    String? focusAspect,
  }) async {
    _log.info('createCharacter', data: {
      'gender': gender,
      'skinTone': skinTone,
      'focus': focusAspect,
    });

    try {
      await _functions.httpsCallable('createCharacter').call({
        'name': name.trim(),
        'gender': gender,
        'skinTone': skinTone,
        if (personalityCode != null) 'personalityCode': personalityCode,
        if (traitPercentages != null) 'traitPercentages': traitPercentages,
        if (focusAspect != null) 'focusAspect': focusAspect,
      });
    } on FirebaseFunctionsException catch (e, st) {
      throw _errorMapper.mapFunctions(e, st);
    } catch (e, st) {
      throw _errorMapper.mapUnknown(e, st);
    }
  }
}

@Riverpod(keepAlive: true)
CharacterRepository characterRepository(Ref ref) {
  return CharacterRepository(
    functions: ref.watch(firebaseFunctionsProvider),
    errorMapper: ref.watch(firebaseErrorMapperProvider),
  );
}
