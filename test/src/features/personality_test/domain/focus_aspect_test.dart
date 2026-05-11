import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/personality_test/domain/focus_aspect.dart';

void main() {
  group('FocusAspect.fromWire', () {
    test('null → null', () {
      expect(FocusAspect.fromWire(null), isNull);
    });

    test('valid name → correct value', () {
      for (final aspect in FocusAspect.values) {
        expect(FocusAspect.fromWire(aspect.name), aspect);
      }
    });

    test('unknown string → null', () {
      expect(FocusAspect.fromWire('nonexistent'), isNull);
    });
  });

  group('FocusAspect.wireName', () {
    test('returns enum name', () {
      expect(FocusAspect.focus.wireName, 'focus');
      expect(FocusAspect.balance.wireName, 'balance');
    });
  });

  group('FocusAspect properties', () {
    test('every value has a label', () {
      for (final aspect in FocusAspect.values) {
        expect(aspect.label.isNotEmpty, true);
      }
    });

    test('every value has an emoji', () {
      for (final aspect in FocusAspect.values) {
        expect(aspect.emoji.isNotEmpty, true);
      }
    });
  });
}
