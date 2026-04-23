import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dashboard/admin_dashboard_screen.dart';
import 'admin_sign_in_screen.dart';

/// Routes between three states:
///  1. Not signed in        → [AdminSignInScreen]
///  2. Signed in, not admin → [_NoAccessScreen]
///  3. Signed in, admin     → [AdminDashboardScreen]
///
/// Admin status is determined by the `admin: true` custom claim on the
/// user's ID token.
class AdminAuthGate extends ConsumerStatefulWidget {
  const AdminAuthGate({super.key});

  @override
  ConsumerState<AdminAuthGate> createState() => _AdminAuthGateState();
}

class _AdminAuthGateState extends ConsumerState<AdminAuthGate> {
  /// Forces a fresh ID token so custom claims set on the server are visible
  /// immediately after being granted.
  Future<bool> _checkAdmin(User user) async {
    final token = await user.getIdTokenResult(true);
    return token.claims?['admin'] == true;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, authSnap) {
        if (authSnap.connectionState == ConnectionState.waiting) {
          return const _LoadingScreen();
        }
        final user = authSnap.data;
        if (user == null) {
          return const AdminSignInScreen();
        }
        return FutureBuilder<bool>(
          future: _checkAdmin(user),
          builder: (context, adminSnap) {
            if (!adminSnap.hasData) return const _LoadingScreen();
            return adminSnap.data!
                ? const AdminDashboardScreen()
                : const _NoAccessScreen();
          },
        );
      },
    );
  }
}

class _LoadingScreen extends StatelessWidget {
  const _LoadingScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}

class _NoAccessScreen extends StatelessWidget {
  const _NoAccessScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.lock_outline, size: 56),
            const SizedBox(height: 16),
            const Text(
              'У вас нет прав администратора',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              'Если это ошибка — обратитесь к другому админу.',
              style: TextStyle(color: Colors.white60),
            ),
            const SizedBox(height: 24),
            FilledButton.tonal(
              onPressed: () => FirebaseAuth.instance.signOut(),
              child: const Text('Выйти'),
            ),
          ],
        ),
      ),
    );
  }
}
