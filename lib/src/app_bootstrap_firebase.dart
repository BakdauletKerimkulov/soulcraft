import 'dart:io' show Platform;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';

import 'app_bootstrap.dart';
import 'core/firebase/firebase_providers.dart';

/// Emulator host — simulators see localhost, real devices need the
/// development machine's LAN IP.
const _lanHost = '192.168.1.102';
const _localhost = '127.0.0.1';

extension AppBootstrapFirebase on AppBootstrap {
  /// Connect to local Firebase emulators for development.
  Future<void> setupEmulators() async {
    final host = !kIsWeb && (Platform.isIOS || Platform.isAndroid) ? _lanHost : _localhost;

    await FirebaseAuth.instance.useAuthEmulator(host, 9099);
    FirebaseFirestore.instance.useFirestoreEmulator(host, 8081);
    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: false,
    );
    FirebaseFunctions.instanceFor(region: kCloudFunctionsRegion).useFunctionsEmulator(host, 5001);
    await FirebaseStorage.instance.useStorageEmulator(host, 9199);
  }
}
