import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/utils/formatters.dart';

void main() {
  group('formatCooldown', () {
    test('seconds only', () {
      expect(formatCooldown(45), '45 сек');
    });

    test('zero seconds', () {
      expect(formatCooldown(0), '0 сек');
    });

    test('exactly one minute', () {
      expect(formatCooldown(60), '1 мин');
    });

    test('minutes and seconds', () {
      expect(formatCooldown(90), '1 мин 30 сек');
    });

    test('multiple minutes, no remainder', () {
      expect(formatCooldown(300), '5 мин');
    });

    test('multiple minutes with remainder', () {
      expect(formatCooldown(125), '2 мин 5 сек');
    });

    test('59 seconds (boundary)', () {
      expect(formatCooldown(59), '59 сек');
    });
  });
}
