/// What the user wants to focus on improving.
/// Chosen after the personality test; seeds task selection weights.
enum FocusAspect {
  focus,
  communication,
  creativity,
  health,
  family,
  balance;

  String get wireName => name;

  static FocusAspect? fromWire(String? raw) {
    if (raw == null) return null;
    return FocusAspect.values.cast<FocusAspect?>().firstWhere(
          (a) => a?.name == raw,
          orElse: () => null,
        );
  }

  String get label => switch (this) {
        focus => 'Фокус',
        communication => 'Коммуникация',
        creativity => 'Креативность',
        health => 'Здоровье',
        family => 'Семья и отношения',
        balance => 'Баланс',
      };

  String get emoji => switch (this) {
        focus => '🎯',
        communication => '💬',
        creativity => '🎨',
        health => '💪',
        family => '❤️',
        balance => '⚖️',
      };
}
