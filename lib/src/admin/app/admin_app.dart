import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/admin_auth_gate.dart';
import '../theme/admin_theme.dart';

/// Root widget of the admin web panel.
class AdminApp extends ConsumerWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Soulcraft Admin',
      theme: buildAdminTheme(),
      debugShowCheckedModeBanner: false,
      home: const AdminAuthGate(),
    );
  }
}
