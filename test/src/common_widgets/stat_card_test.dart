import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/common_widgets/stat_card.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

  group('StatCard', () {
    testWidgets('displays value and label', (tester) async {
      await tester.pumpWidget(
        wrap(
          const StatCard(
            icon: Icons.star,
            iconColor: Colors.amber,
            value: '42',
            label: 'Points',
          ),
        ),
      );

      expect(find.text('42'), findsOneWidget);
      expect(find.text('Points'), findsOneWidget);
    });

    testWidgets('displays icon', (tester) async {
      await tester.pumpWidget(
        wrap(
          const StatCard(
            icon: Icons.bolt,
            iconColor: Colors.yellow,
            value: '10',
            label: 'Energy',
          ),
        ),
      );

      expect(find.byIcon(Icons.bolt), findsOneWidget);
    });

    testWidgets('fires onTap when provided', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        wrap(
          StatCard(
            icon: Icons.star,
            iconColor: Colors.amber,
            value: '5',
            label: 'Tap',
            onTap: () => tapped = true,
          ),
        ),
      );

      await tester.tap(find.byType(InkWell));
      expect(tapped, true);
    });

    testWidgets('no InkWell when onTap is null', (tester) async {
      await tester.pumpWidget(
        wrap(
          const StatCard(
            icon: Icons.star,
            iconColor: Colors.amber,
            value: '5',
            label: 'No tap',
          ),
        ),
      );

      expect(find.byType(InkWell), findsNothing);
    });

    testWidgets('applies custom width', (tester) async {
      await tester.pumpWidget(
        wrap(
          const StatCard(
            icon: Icons.star,
            iconColor: Colors.amber,
            value: '5',
            label: 'Wide',
            width: 200,
          ),
        ),
      );

      final containers = tester
          .widgetList<Container>(find.byType(Container))
          .where((c) => c.constraints?.maxWidth == 200);
      expect(containers, isNotEmpty);
    });
  });
}
