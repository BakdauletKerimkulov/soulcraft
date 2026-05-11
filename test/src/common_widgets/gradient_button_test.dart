import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/common_widgets/gradient_button.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

  group('GradientButton', () {
    testWidgets('renders child', (tester) async {
      await tester.pumpWidget(wrap(
        GradientButton(
          onPressed: () {},
          child: const Text('Tap me'),
        ),
      ));

      expect(find.text('Tap me'), findsOneWidget);
    });

    testWidgets('fires onPressed callback', (tester) async {
      var tapped = false;
      await tester.pumpWidget(wrap(
        GradientButton(
          onPressed: () => tapped = true,
          child: const Text('Go'),
        ),
      ));

      await tester.tap(find.text('Go'));
      expect(tapped, true);
    });

    testWidgets('disabled state: opacity 0.4', (tester) async {
      await tester.pumpWidget(wrap(
        const GradientButton(
          onPressed: null,
          child: Text('Disabled'),
        ),
      ));

      final opacity = tester.widget<Opacity>(find.byType(Opacity));
      expect(opacity.opacity, 0.4);
    });

    testWidgets('enabled state: opacity 1.0', (tester) async {
      await tester.pumpWidget(wrap(
        GradientButton(
          onPressed: () {},
          child: const Text('Enabled'),
        ),
      ));

      final opacity = tester.widget<Opacity>(find.byType(Opacity));
      expect(opacity.opacity, 1.0);
    });

    testWidgets('does not fire callback when disabled', (tester) async {
      var tapped = false;
      await tester.pumpWidget(wrap(
        GradientButton(
          onPressed: null,
          child: const Text('No'),
        ),
      ));

      await tester.tap(find.text('No'));
      expect(tapped, false);
    });

    testWidgets('uses gradient decoration', (tester) async {
      await tester.pumpWidget(wrap(
        GradientButton(
          onPressed: () {},
          child: const Text('Test'),
        ),
      ));

      final container = tester.widget<Container>(
        find.descendant(
          of: find.byType(GradientButton),
          matching: find.byType(Container),
        ).last,
      );
      final decoration = container.decoration as BoxDecoration?;
      expect(decoration?.gradient, isA<LinearGradient>());
    });
  });
}
