import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../errors/firebase_error_mapper.dart';

part 'firebase_providers.g.dart';

/// Region for Cloud Functions — Mumbai (co-located with Firestore).
const kCloudFunctionsRegion = 'asia-south1';

/// Override via `flutter run --dart-define=USE_EMULATORS=true`.
const _useEmulators = bool.fromEnvironment('USE_EMULATORS', defaultValue: false);

@Riverpod(keepAlive: true)
FirebaseAuth firebaseAuth(Ref ref) {
  final auth = FirebaseAuth.instance;
  if (_useEmulators && kDebugMode) {
    auth.useAuthEmulator('localhost', 9099);
  }
  return auth;
}

@Riverpod(keepAlive: true)
FirebaseFirestore firestore(Ref ref) {
  final firestore = FirebaseFirestore.instance;
  if (_useEmulators && kDebugMode) {
    firestore.useFirestoreEmulator('localhost', 8080);
  }
  return firestore;
}

@Riverpod(keepAlive: true)
FirebaseFunctions firebaseFunctions(Ref ref) {
  final functions = FirebaseFunctions.instanceFor(region: kCloudFunctionsRegion);
  if (_useEmulators && kDebugMode) {
    functions.useFunctionsEmulator('localhost', 5001);
  }
  return functions;
}

@Riverpod(keepAlive: true)
FirebaseStorage firebaseStorage(Ref ref) {
  final storage = FirebaseStorage.instance;
  if (_useEmulators && kDebugMode) {
    storage.useStorageEmulator('localhost', 9199);
  }
  return storage;
}

@Riverpod(keepAlive: true)
FirebaseErrorMapper firebaseErrorMapper(Ref ref) {
  return const FirebaseErrorMapper();
}
