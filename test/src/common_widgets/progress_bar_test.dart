import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/common_widgets/progress_bar.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(
    home: Scaffold(body: SizedBox(width: 200, child: child)),
  );

  group('ProgressBar', () {
    testWidgets('renders without error', (tester) async {
      await tester.pumpWidget(wrap(const ProgressBar(value: 0.5)));
      expect(find.byType(ProgressBar), findsOneWidget);
    });

    testWidgets('uses FractionallySizedBox for fill', (tester) async {
      await tester.pumpWidget(wrap(const ProgressBar(value: 0.7)));
      final fractional = tester.widget<FractionallySizedBox>(
        find.byType(FractionallySizedBox),
      );
      expect(fractional.widthFactor, 0.7);
    });

    testWidgets('clamps value to 0 when negative', (tester) async {
      await tester.pumpWidget(wrap(const ProgressBar(value: -0.5)));
      final fractional = tester.widget<FractionallySizedBox>(
        find.byType(FractionallySizedBox),
      );
      expect(fractional.widthFactor, 0.0);
    });

    testWidgets('clamps value to 1 when > 1', (tester) async {
      await tester.pumpWidget(wrap(const ProgressBar(value: 1.5)));
      final fractional = tester.widget<FractionallySizedBox>(
        find.byType(FractionallySizedBox),
      );
      expect(fractional.widthFactor, 1.0);
    });

    testWidgets('respects custom height', (tester) async {
      await tester.pumpWidget(wrap(const ProgressBar(value: 0.5, height: 20)));
      // The outer Container sets height directly via constructor param
      final containers = tester
          .widgetList<Container>(find.byType(Container))
          .where((c) => c.constraints?.maxHeight == 20);
      expect(containers, isNotEmpty);
    });

    testWidgets('zero value renders empty bar', (tester) async {
      await tester.pumpWidget(wrap(const ProgressBar(value: 0)));
      final fractional = tester.widget<FractionallySizedBox>(
        find.byType(FractionallySizedBox),
      );
      expect(fractional.widthFactor, 0.0);
    });

    testWidgets('full value renders complete bar', (tester) async {
      await tester.pumpWidget(wrap(const ProgressBar(value: 1.0)));
      final fractional = tester.widget<FractionallySizedBox>(
        find.byType(FractionallySizedBox),
      );
      expect(fractional.widthFactor, 1.0);
    });
  });
}
