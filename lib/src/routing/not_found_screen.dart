import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soulcraft/src/constants/app_sizes.dart';
import 'package:soulcraft/src/constants/app_theme.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key, required this.uri});
  final String uri;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.white70),
              gapH12,
              Text(
                'Страница не найдена: $uri',
                style: const TextStyle(color: Colors.white),
              ),
              gapH12,
              ElevatedButton(
                onPressed: () => context.pushReplacementNamed('/'),
                child: const Text('На главную'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
