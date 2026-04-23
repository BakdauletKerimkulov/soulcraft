import 'package:freezed_annotation/freezed_annotation.dart';

import 'scoring.dart';

part 'personality_type.freezed.dart';
part 'personality_type.g.dart';

/// MBTI-style dichotomy derived from Big Five scores.
/// E(xtraversion) → E/I
/// O(penness) → N/S  (Intuitive / Sensing)
/// A(greeableness) → F/T  (Feeling / Thinking)
/// C(onscientiousness) → J/P (Judging / Perceiving)
/// N(euroticism) → T/A suffix (Turbulent / Assertive)
@freezed
abstract class PersonalityType with _$PersonalityType {
  const factory PersonalityType({
    required String code, // e.g. "INTJ"
    required String variant, // "A" or "T"
    required String fullCode, // e.g. "INTJ-T"
    required String nameEn,
    required String nameRu,
    required String group, // Analyst / Diplomat / Sentinel / Explorer
    required String groupRu,
    required String descriptionRu,
    @Default('') String emoji,
    @Default({}) Map<String, double> percentages, // E/O/A/C/N domain percentages
  }) = _PersonalityType;

  factory PersonalityType.fromJson(Map<String, dynamic> json) =>
      _$PersonalityTypeFromJson(json);
}

/// Maps Big Five processAnswers() results → 16personalities type.
PersonalityType derivePersonalityType(Map<String, BFDomainResult> scores) {
  // Compute percentage for each domain (score / (count * 5) * 100).
  double pct(String domain) {
    final d = scores[domain];
    if (d == null || d.count == 0) return 50;
    return (d.score / (d.count * 5)) * 100;
  }

  final eP = pct('E');
  final oP = pct('O');
  final aP = pct('A');
  final cP = pct('C');
  final nP = pct('N');

  // Derive 4-letter code
  final ei = eP >= 50 ? 'E' : 'I';
  final sn = oP >= 50 ? 'N' : 'S'; // high Openness = iNtuitive
  final tf = aP >= 50 ? 'F' : 'T'; // high Agreeableness = Feeling
  final jp = cP >= 50 ? 'J' : 'P'; // high Conscientiousness = Judging
  final variant = nP >= 50 ? 'T' : 'A'; // high Neuroticism = Turbulent

  final code = '$ei$sn$tf$jp';
  final fullCode = '$code-$variant';

  final info = _typeInfo[code]!;
  return PersonalityType(
    code: code,
    variant: variant,
    fullCode: fullCode,
    nameEn: info.nameEn,
    nameRu: info.nameRu,
    group: info.group,
    groupRu: info.groupRu,
    descriptionRu: info.descriptionRu,
    emoji: info.emoji,
    percentages: {'E': eP, 'O': oP, 'A': aP, 'C': cP, 'N': nP},
  );
}

class _TypeInfo {
  final String nameEn;
  final String nameRu;
  final String group;
  final String groupRu;
  final String descriptionRu;
  final String emoji;
  const _TypeInfo(this.nameEn, this.nameRu, this.group, this.groupRu,
      this.descriptionRu, this.emoji);
}

const _typeInfo = <String, _TypeInfo>{
  // ── Analysts (Аналитики) ──
  'INTJ': _TypeInfo(
    'Architect',
    'Архитектор',
    'Analysts',
    'Аналитики',
    'Стратегический мыслитель с богатым воображением и амбициозным планом на всё. '
        'Предпочитает действовать в одиночку, полагаясь на логику и долгосрочное видение. '
        'Ценит компетентность и независимость, стремится к совершенству во всём.',
    '🧠',
  ),
  'INTP': _TypeInfo(
    'Logician',
    'Логик',
    'Analysts',
    'Аналитики',
    'Инновационный изобретатель с неутолимой жаждой знаний. '
        'Обожает теоретические размышления и поиск логических закономерностей. '
        'Обладает блестящим аналитическим умом, часто погружён в свои мысли.',
    '🔬',
  ),
  'ENTJ': _TypeInfo(
    'Commander',
    'Командир',
    'Analysts',
    'Аналитики',
    'Смелый и решительный лидер, который всегда находит путь к цели. '
        'Обладает природной харизмой и организаторскими способностями. '
        'Не терпит неэффективности и требователен как к себе, так и к окружающим.',
    '👑',
  ),
  'ENTP': _TypeInfo(
    'Debater',
    'Полемист',
    'Analysts',
    'Аналитики',
    'Находчивый и остроумный мыслитель, обожающий интеллектуальные вызовы. '
        'Любит разбирать идеи на части и спорить ради удовольствия. '
        'Энергичен, изобретателен и не боится бросать вызов устоявшимся нормам.',
    '⚡',
  ),

  // ── Diplomats (Дипломаты) ──
  'INFJ': _TypeInfo(
    'Advocate',
    'Активист',
    'Diplomats',
    'Дипломаты',
    'Тихий и вдохновляющий идеалист с глубокой интуицией и стремлением помогать другим. '
        'Несмотря на замкнутость, способен оказывать сильное влияние на окружающих. '
        'Обладает редким сочетанием мечтательности и решительности.',
    '🌟',
  ),
  'INFP': _TypeInfo(
    'Mediator',
    'Посредник',
    'Diplomats',
    'Дипломаты',
    'Поэтичная и добросердечная натура, руководствующаяся внутренними ценностями. '
        'Стремится видеть лучшее в людях и обладает богатым воображением. '
        'Глубоко эмоционален и предан своим идеалам.',
    '🦋',
  ),
  'ENFJ': _TypeInfo(
    'Protagonist',
    'Протагонист',
    'Diplomats',
    'Дипломаты',
    'Харизматичный и вдохновляющий лидер, заботящийся о развитии окружающих. '
        'Умеет видеть потенциал в каждом человеке и мотивировать на достижения. '
        'Обладает сильной эмпатией и организаторскими способностями.',
    '🎭',
  ),
  'ENFP': _TypeInfo(
    'Campaigner',
    'Борец',
    'Diplomats',
    'Дипломаты',
    'Энтузиаст с творческим мышлением, легко заводящий новые знакомства. '
        'Энергичен и полон идей, ценит свободу и возможность самовыражения. '
        'Превращает любую ситуацию в приключение и заражает окружающих оптимизмом.',
    '🔥',
  ),

  // ── Sentinels (Хранители) ──
  'ISTJ': _TypeInfo(
    'Logistician',
    'Логист',
    'Sentinels',
    'Хранители',
    'Практичный и ответственный человек, на которого всегда можно положиться. '
        'Ценит порядок, традиции и чёткое выполнение обязанностей. '
        'Надёжен и трудолюбив, предпочитает проверенные методы.',
    '📋',
  ),
  'ISFJ': _TypeInfo(
    'Defender',
    'Защитник',
    'Sentinels',
    'Хранители',
    'Преданный и заботливый защитник, всегда готовый встать на защиту близких. '
        'Внимателен к деталям, надёжен и скромен, действует за кулисами. '
        'Обладает сильным чувством долга и ответственности.',
    '🛡️',
  ),
  'ESTJ': _TypeInfo(
    'Executive',
    'Менеджер',
    'Sentinels',
    'Хранители',
    'Превосходный организатор, умеющий управлять людьми и проектами. '
        'Ценит порядок, следование правилам и дисциплину. '
        'Прямолинеен и решителен, ожидает от других высокого уровня самоотдачи.',
    '💼',
  ),
  'ESFJ': _TypeInfo(
    'Consul',
    'Консул',
    'Sentinels',
    'Хранители',
    'Заботливый и общительный человек, создающий комфортную атмосферу для всех. '
        'Ценит гармонию в отношениях и верен традициям. '
        'Обладает сильным чувством долга перед обществом и близкими.',
    '🤝',
  ),

  // ── Explorers (Искатели) ──
  'ISTP': _TypeInfo(
    'Virtuoso',
    'Виртуоз',
    'Explorers',
    'Искатели',
    'Смелый и практичный экспериментатор, мастер на все руки. '
        'Любит разбирать вещи и понимать, как они работают. '
        'Спокоен, наблюдателен и ценит личную свободу.',
    '🔧',
  ),
  'ISFP': _TypeInfo(
    'Adventurer',
    'Авантюрист',
    'Explorers',
    'Искатели',
    'Гибкий и обаятельный человек с тонким художественным вкусом. '
        'Живёт в гармонии со своими чувствами и предпочитает спонтанность. '
        'Исследует мир через призму красоты и личного опыта.',
    '🎨',
  ),
  'ESTP': _TypeInfo(
    'Entrepreneur',
    'Делец',
    'Explorers',
    'Искатели',
    'Энергичный и наблюдательный человек, живущий настоящим моментом. '
        'Обладает острым умом и быстрой реакцией, любит риск и новые впечатления. '
        'Предприимчив и прагматичен, предпочитает действия разговорам.',
    '🎯',
  ),
  'ESFP': _TypeInfo(
    'Entertainer',
    'Развлекатель',
    'Explorers',
    'Искатели',
    'Энергичный и весёлый человек, превращающий любую ситуацию в праздник. '
        'Обожает быть в центре внимания и дарить радость окружающим. '
        'Щедр, спонтанен и легко находит общий язык с людьми.',
    '🎉',
  ),
};

/// All 16 type codes in order.
const allTypeCodes = [
  'INTJ', 'INTP', 'ENTJ', 'ENTP',
  'INFJ', 'INFP', 'ENFJ', 'ENFP',
  'ISTJ', 'ISFJ', 'ESTJ', 'ESFJ',
  'ISTP', 'ISFP', 'ESTP', 'ESFP',
];

/// Group colors for UI.
const groupColors = {
  'Analysts': 0xFF9B59B6, // purple
  'Diplomats': 0xFF2ECC71, // green
  'Sentinels': 0xFF3498DB, // blue
  'Explorers': 0xFFE67E22, // orange
};
