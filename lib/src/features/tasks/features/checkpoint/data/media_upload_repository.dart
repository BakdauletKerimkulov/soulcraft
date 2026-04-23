import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'media_upload_repository.g.dart';

/// Uploads session media (photo checkpoints) to Firebase Storage.
///
/// Returns the storage path (not a download URL) — signed URLs are generated
/// server-side on demand when an auditor needs to inspect evidence.
class MediaUploadRepository {
  MediaUploadRepository({FirebaseStorage? storage})
      : _storage = storage ?? FirebaseStorage.instance;

  final FirebaseStorage _storage;

  /// Upload a photo for a session checkpoint.
  ///
  /// Returns the storage path, e.g.
  /// `users/abc/sessions/meditation_17.../forceCamera_170123.jpg`.
  Future<String> uploadCheckpointPhoto({
    required File photo,
    required String uid,
    required String sessionId,
    required String checkpointId,
  }) async {
    final ts = DateTime.now().millisecondsSinceEpoch;
    final path = 'users/$uid/sessions/$sessionId/${checkpointId}_$ts.jpg';

    final ref = _storage.ref(path);
    await ref.putFile(
      photo,
      SettableMetadata(contentType: 'image/jpeg'),
    );
    return path;
  }
}

@Riverpod(keepAlive: true)
MediaUploadRepository mediaUploadRepository(Ref ref) =>
    MediaUploadRepository();
