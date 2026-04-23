import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'firebase_options.dart';
import 'src/admin/app/admin_app.dart';

/// Entry point for the admin web panel.
///
/// Build with: `flutter build web -t lib/main_admin.dart`
///
/// Keeps admin code out of the mobile bundle — `main.dart` imports only
/// client features, `main_admin.dart` imports only admin features.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const ProviderScope(child: AdminApp()));
}
