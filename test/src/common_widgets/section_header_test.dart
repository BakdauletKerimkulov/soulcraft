import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/common_widgets/section_header.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

  group('SectionHeader', () {
    testWidgets('displays icon and title', (tester) async {
      await tester.pumpWidget(wrap(
        const SectionHeader(icon: Icons.settings, title: 'Settings'),
      ));

      expect(find.byIcon(Icons.settings), findsOneWidget);
      expect(find.text('Settings'), findsOneWidget);
    });

    testWidgets('shows trailing widget when provided', (tester) async {
      await tester.pumpWidget(wrap(
        const SectionHeader(
          icon: Icons.star,
          title: 'Awards',
          trailing: Icon(Icons.chevron_right),
        ),
      ));

      expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    });

    testWidgets('no trailing when not provided', (tester) async {
      await tester.pumpWidget(wrap(
        const SectionHeader(icon: Icons.star, title: 'Simple'),
      ));

      expect(find.byIcon(Icons.chevron_right), findsNothing);
    });
  });
}
