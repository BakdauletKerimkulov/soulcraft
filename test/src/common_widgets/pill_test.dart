import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/common_widgets/pill.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

  group('Pill', () {
    testWidgets('renders child', (tester) async {
      await tester.pumpWidget(wrap(
        const Pill(
          bg: Colors.blue,
          border: Colors.white,
          child: Text('Tag'),
        ),
      ));

      expect(find.text('Tag'), findsOneWidget);
    });

    testWidgets('applies bg and border colors', (tester) async {
      await tester.pumpWidget(wrap(
        const Pill(
          bg: Colors.red,
          border: Colors.green,
          child: Text('X'),
        ),
      ));

      final container = tester.widget<Container>(find.byType(Container));
      final decoration = container.decoration as BoxDecoration;
      expect(decoration.color, Colors.red);
      expect(decoration.border, isNotNull);
    });

    testWidgets('has rounded border radius', (tester) async {
      await tester.pumpWidget(wrap(
        const Pill(
          bg: Colors.blue,
          border: Colors.white,
          child: Text('Round'),
        ),
      ));

      final container = tester.widget<Container>(find.byType(Container));
      final decoration = container.decoration as BoxDecoration;
      expect(decoration.borderRadius, BorderRadius.circular(99));
    });
  });
}
