/// RPG hero class derived from personality type.
///
/// Use [fromPersonalityCode] to derive from a Big Five personality code.
enum HeroType {
  warrior,
  strategist,
  healer,
  explorer,
  scholar;

  String get title => switch (this) {
        warrior => 'Воин',
        strategist => 'Стратег',
        healer => 'Целитель',
        explorer => 'Исследователь',
        scholar => 'Учёный',
      };

  String get description => switch (this) {
        warrior => 'Активный и смелый, всегда готов к действию',
        strategist => 'Думает на шаг вперёд, планирует и анализирует',
        healer => 'Заботливый и эмпатичный, помогает другим',
        explorer => 'Любит новое, творческий и любознательный',
        scholar => 'Стремится к знаниям и самосовершенствованию',
      };

  List<String> get strengths => switch (this) {
        warrior => const ['Физическая сила', 'Лидерство', 'Решительность'],
        strategist => const ['Логика', 'Планирование', 'Аналитика'],
        healer => const ['Эмпатия', 'Помощь', 'Коммуникация'],
        explorer => const ['Креативность', 'Любознательность', 'Адаптивность'],
        scholar => const ['Обучаемость', 'Концентрация', 'Мудрость'],
      };

  /// Derive hero type from a personality code (e.g. "INTJ", "ESFP").
  static HeroType fromPersonalityCode(String? code) {
    if (code == null) return warrior;
    if (code.contains('NT')) return strategist;
    if (code.contains('NF')) return healer;
    if (code.startsWith('E') && code.contains('S')) return warrior;
    if (code.contains('SP')) return explorer;
    return scholar;
  }
}
