import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/character/domain/character_model.dart';
import 'package:soulcraft/src/features/character/domain/stat_type.dart';

void main() {
  group('StatType.tryFromName', () {
    test('valid names return correct StatType', () {
      expect(StatType.tryFromName('focus'), StatType.focus);
      expect(StatType.tryFromName('communication'), StatType.communication);
      expect(StatType.tryFromName('creativity'), StatType.creativity);
      expect(StatType.tryFromName('physical'), StatType.physical);
      expect(StatType.tryFromName('family'), StatType.family);
    });

    test('unknown name returns null', () {
      expect(StatType.tryFromName('unknown'), isNull);
      expect(StatType.tryFromName(''), isNull);
    });
  });

  group('StatType.valueOf', () {
    const stats = Stats(
      focus: 15,
      communication: 20,
      creativity: 25,
      physical: 30,
      family: 35,
    );

    test('reads correct value from Stats', () {
      expect(StatType.focus.valueOf(stats), 15);
      expect(StatType.communication.valueOf(stats), 20);
      expect(StatType.creativity.valueOf(stats), 25);
      expect(StatType.physical.valueOf(stats), 30);
      expect(StatType.family.valueOf(stats), 35);
    });
  });

  group('StatType properties', () {
    test('every type has an emoji', () {
      for (final type in StatType.values) {
        expect(type.emoji.isNotEmpty, true);
      }
    });

    test('every type has a label', () {
      for (final type in StatType.values) {
        expect(type.label.isNotEmpty, true);
      }
    });
  });
}
