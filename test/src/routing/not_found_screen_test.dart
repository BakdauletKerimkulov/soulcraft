import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/routing/not_found_screen.dart';

void main() {
  group('NotFoundScreen', () {
    testWidgets('displays the URI', (tester) async {
      await tester.pumpWidget(
        const NotFoundScreen(uri: '/unknown/path'),
      );

      expect(find.textContaining('/unknown/path'), findsOneWidget);
    });

    testWidgets('displays error icon', (tester) async {
      await tester.pumpWidget(
        const NotFoundScreen(uri: '/test'),
      );

      expect(find.byIcon(Icons.error_outline), findsOneWidget);
    });

    testWidgets('has a home button', (tester) async {
      await tester.pumpWidget(
        const NotFoundScreen(uri: '/test'),
      );

      expect(find.text('На главную'), findsOneWidget);
      expect(find.byType(ElevatedButton), findsOneWidget);
    });

    testWidgets('shows "Страница не найдена" message', (tester) async {
      await tester.pumpWidget(
        const NotFoundScreen(uri: '/missing'),
      );

      expect(find.textContaining('Страница не найдена'), findsOneWidget);
    });
  });
}
