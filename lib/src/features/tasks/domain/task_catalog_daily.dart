import 'task.dart';
import 'task_category.dart';
import 'task_frequency.dart';

/// Daily and weekly tasks — local fallback catalog.
/// In production, tasks come from Firestore `/tasks/`.
final dailyTaskCatalog = <Task>[
  // ── Здоровье ──
  Task(
    id: 'health_steps',
    title: 'Пройди 10 000 шагов',
    description: 'Данные считываются из шагомера',
    category: TaskCategory.health,
    rewardCoins: 50,
    rewardExp: 30,
    icon: '🚶',
    verification: Verification.passive(
      level: VerificationLevel.strict,
      duration: 0,
      sensorConfig: SensorConfig(metric: 'steps', target: 10000),
    ),
  ),
  Task(
    id: 'health_posture',
    title: 'Выпрями спину',
    description: 'Камера проверит твою осанку',
    category: TaskCategory.health,
    rewardCoins: 25,
    rewardExp: 15,
    icon: '🧍',
    verification: Verification.camera(
      level: VerificationLevel.strict,
      holdDuration: 10,
    ),
  ),
  Task(
    id: 'health_exercise',
    title: 'Сделай 20 приседаний',
    description: 'Выполни за 30 секунд',
    category: TaskCategory.health,
    rewardCoins: 30,
    rewardExp: 20,
    icon: '💪',
    verification: Verification.passive(
      level: VerificationLevel.enhanced,
      duration: 30,
      selfReportConfig: SelfReportConfig(
        prompt: 'Выполнил приседания',
        targetCount: 1,
      ),
    ),
  ),
  Task(
    id: 'health_water',
    title: 'Выпей 8 стаканов воды',
    description: 'Дневная норма ~2 литра',
    category: TaskCategory.health,
    rewardCoins: 10,
    rewardExp: 5,
    icon: '💧',
    verification: Verification.passive(
      level: VerificationLevel.basic,
      duration: 0,
      selfReportConfig: SelfReportConfig(
        cooldownSeconds: 0,
        trustWeight: 0.3,
        prompt: 'Выпей стакан воды',
        targetCount: 8,
      ),
    ),
  ),

  // ── Фокус ──
  Task(
    id: 'focus_meditation',
    title: 'Медитация 10 минут',
    description: 'Закрой глаза и следуй за дыханием',
    category: TaskCategory.focus,
    rewardCoins: 40,
    rewardExp: 25,
    icon: '🧘',
    verification: Verification.passive(
      level: VerificationLevel.enhanced,
      duration: 600,
      hasAudio: true,
    ),
  ),
  Task(
    id: 'focus_deep_work',
    title: 'Глубокая работа 25 минут',
    description: 'Работай без отвлечений',
    category: TaskCategory.focus,
    rewardCoins: 50,
    rewardExp: 30,
    icon: '🎯',
    verification: Verification.passive(
      level: VerificationLevel.basic,
      duration: 1500,
    ),
  ),
  Task(
    id: 'focus_breathing',
    title: 'Дыхательная практика',
    description: '3 минуты глубокого дыхания',
    category: TaskCategory.focus,
    rewardCoins: 20,
    rewardExp: 15,
    icon: '🌬️',
    verification: Verification.passive(
      level: VerificationLevel.basic,
      duration: 180,
    ),
  ),
  Task(
    id: 'focus_reading',
    title: 'Прочитай 10 страниц',
    description: 'Читай и напиши краткий вывод',
    category: TaskCategory.focus,
    rewardCoins: 40,
    rewardExp: 25,
    icon: '📖',
    verification: Verification.interaction(
      level: VerificationLevel.basic,
      timerDuration: 600,
      trackAppFocus: true,
    ),
  ),

  // ── Креативность ──
  Task(
    id: 'creative_10_ideas',
    title: 'Придумай 10 идей',
    description: 'AI проверит уникальность и осмысленность',
    category: TaskCategory.creativity,
    rewardCoins: 45,
    rewardExp: 30,
    icon: '💡',
    verification: Verification.interaction(
      level: VerificationLevel.enhanced,
    ),
  ),
  Task(
    id: 'creative_sketch',
    title: 'Сделай набросок',
    description: 'Нарисуй что-нибудь и сфотографируй',
    category: TaskCategory.creativity,
    rewardCoins: 35,
    rewardExp: 20,
    icon: '🎨',
    verification: Verification.interaction(
      level: VerificationLevel.basic,
      requiresMedia: true,
    ),
  ),
  Task(
    id: 'creative_reflection',
    title: 'Рефлексия дня',
    description: 'Запиши мысли о прошедшем дне',
    category: TaskCategory.creativity,
    rewardCoins: 35,
    rewardExp: 20,
    icon: '✍️',
    verification: Verification.interaction(
      level: VerificationLevel.basic,
    ),
  ),

  // ── Коммуникация ──
  Task(
    id: 'comm_write_message',
    title: 'Напиши человеку',
    description: 'Напиши кому-то важное сообщение',
    category: TaskCategory.communication,
    rewardCoins: 50,
    rewardExp: 30,
    icon: '💬',
    verification: Verification.interaction(
      level: VerificationLevel.enhanced,
      requiresMedia: true,
    ),
  ),

  // ── Семейные ценности ──
  Task(
    id: 'family_gratitude',
    title: 'Благодарность',
    description: 'Скажи кому-то спасибо',
    category: TaskCategory.family,
    rewardCoins: 30,
    rewardExp: 20,
    icon: '❤️',
    verification: Verification.interaction(
      level: VerificationLevel.basic,
      aiConfig: AiValidationConfig(
        systemPrompt:
            'Пользователь должен написать кому и за что он благодарен. '
            'Проверь что текст содержит конкретного человека и причину благодарности. '
            'Отклони если текст бессмысленный, состоит из случайных символов или не по теме.',
        minTextLength: 10,
        askFollowUp: true,
      ),
    ),
  ),

  // ── Weekly ──
  Task(
    id: 'weekly_deep_work',
    title: 'Глубокая работа 30 минут',
    description: 'Сфокусируйся на самой важной задаче недели',
    category: TaskCategory.focus,
    rewardCoins: 150,
    rewardExp: 80,
    icon: '⚡',
    frequency: TaskFrequency.weekly,
    verification: Verification.hybrid(
      level: VerificationLevel.strict,
      duration: 1800,
    ),
  ),
];
