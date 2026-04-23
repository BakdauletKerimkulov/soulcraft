import 'task.dart';
import 'task_category.dart';
import 'task_frequency.dart';

/// Local fallback catalog. In production, tasks come from Firestore `/tasks/`.
/// Verification configs here must match the server catalog.
/// AI prompts are NOT included — they live server-side only.
final taskCatalog = <Task>[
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
    description: 'Камера отследит выполнение',
    category: TaskCategory.health,
    rewardCoins: 30,
    rewardExp: 20,
    icon: '💪',
    verification: Verification.camera(
      level: VerificationLevel.enhanced,
      holdDuration: 60,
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
        cooldownSeconds: 600,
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
    ),
  ),

  // ── Привычки ──
  Task(
    id: 'habit_meditation',
    title: 'Ежедневная медитация',
    description: '10 минут осознанности каждый день',
    category: TaskCategory.focus,
    rewardCoins: 25,
    rewardExp: 20,
    icon: '🧘',
    frequency: TaskFrequency.habit,
    habitTarget: 21,
    verification: Verification.passive(
      level: VerificationLevel.enhanced,
      duration: 600,
      hasAudio: true,
    ),
  ),
  Task(
    id: 'habit_exercise',
    title: 'Утренняя зарядка',
    description: 'Начинай день с движения',
    category: TaskCategory.health,
    rewardCoins: 25,
    rewardExp: 20,
    icon: '🏃',
    frequency: TaskFrequency.habit,
    habitTarget: 30,
    verification: Verification.camera(
      level: VerificationLevel.enhanced,
      holdDuration: 60,
    ),
  ),
  Task(
    id: 'habit_reading',
    title: 'Чтение перед сном',
    description: '10 страниц каждый вечер',
    category: TaskCategory.focus,
    rewardCoins: 25,
    rewardExp: 20,
    icon: '📚',
    frequency: TaskFrequency.habit,
    habitTarget: 21,
    verification: Verification.interaction(
      level: VerificationLevel.basic,
      timerDuration: 600,
      trackAppFocus: true,
    ),
  ),
  Task(
    id: 'habit_water',
    title: 'Пить воду',
    description: '8 стаканов в день',
    category: TaskCategory.health,
    rewardCoins: 10,
    rewardExp: 5,
    icon: '💧',
    frequency: TaskFrequency.habit,
    habitTarget: 30,
    verification: Verification.passive(
      level: VerificationLevel.basic,
      duration: 0,
      selfReportConfig: SelfReportConfig(
        cooldownSeconds: 600,
        trustWeight: 0.3,
        prompt: 'Выпей стакан воды',
        targetCount: 8,
      ),
    ),
  ),
  Task(
    id: 'habit_gratitude',
    title: 'Дневник благодарности',
    description: 'Запиши 3 вещи за которые благодарен',
    category: TaskCategory.family,
    rewardCoins: 20,
    rewardExp: 15,
    icon: '🙏',
    frequency: TaskFrequency.habit,
    habitTarget: 21,
    verification: Verification.interaction(
      level: VerificationLevel.basic,
    ),
  ),
  Task(
    id: 'habit_breathing',
    title: 'Дыхательная практика',
    description: '3 минуты осознанного дыхания',
    category: TaskCategory.focus,
    rewardCoins: 15,
    rewardExp: 10,
    icon: '🌬️',
    frequency: TaskFrequency.habit,
    habitTarget: 21,
    verification: Verification.passive(
      level: VerificationLevel.basic,
      duration: 180,
    ),
  ),
  Task(
    id: 'habit_reflection',
    title: 'Вечерняя рефлексия',
    description: 'Запиши мысли о прошедшем дне',
    category: TaskCategory.creativity,
    rewardCoins: 20,
    rewardExp: 15,
    icon: '✍️',
    frequency: TaskFrequency.habit,
    habitTarget: 21,
    verification: Verification.interaction(
      level: VerificationLevel.basic,
    ),
  ),
  Task(
    id: 'habit_steps',
    title: '10 000 шагов',
    description: 'Ежедневная норма движения',
    category: TaskCategory.health,
    rewardCoins: 30,
    rewardExp: 20,
    icon: '🚶',
    frequency: TaskFrequency.habit,
    habitTarget: 30,
    verification: Verification.passive(
      level: VerificationLevel.strict,
      duration: 0,
      sensorConfig: SensorConfig(metric: 'steps', target: 10000),
    ),
  ),
  Task(
    id: 'habit_message',
    title: 'Написать близкому',
    description: 'Напиши кому-то важное сообщение',
    category: TaskCategory.communication,
    rewardCoins: 20,
    rewardExp: 15,
    icon: '💬',
    frequency: TaskFrequency.habit,
    habitTarget: 21,
    verification: Verification.interaction(
      level: VerificationLevel.enhanced,
      requiresMedia: true,
    ),
  ),
  Task(
    id: 'habit_focus',
    title: 'Глубокая работа',
    description: '25 минут без отвлечений',
    category: TaskCategory.focus,
    rewardCoins: 30,
    rewardExp: 25,
    icon: '🎯',
    frequency: TaskFrequency.habit,
    habitTarget: 30,
    verification: Verification.passive(
      level: VerificationLevel.basic,
      duration: 1500,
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

// ── Sorting ──

/// Verification type order: passive(0) → camera(1) → interaction(2) → hybrid(3).
int _typeOrder(Verification v) => switch (v) {
      PassiveVerification() => 0,
      CameraVerification() => 1,
      InteractionVerification() => 2,
      HybridVerification() => 3,
    };

/// Verification level order (descending): strict(0) → enhanced(1) → basic(2).
int _levelOrder(VerificationLevel l) => switch (l) {
      VerificationLevel.strict => 0,
      VerificationLevel.enhanced => 1,
      VerificationLevel.basic => 2,
    };

/// Sort tasks: group by verification type, then by level descending (strict first).
List<Task> _sortByDifficulty(Iterable<Task> tasks) {
  final list = tasks.toList();
  list.sort((a, b) {
    final typeCmp = _typeOrder(a.verification).compareTo(_typeOrder(b.verification));
    if (typeCmp != 0) return typeCmp;
    return _levelOrder(a.verification.level).compareTo(_levelOrder(b.verification.level));
  });
  return list;
}

/// Get tasks by frequency, sorted by type → level (strict first).
List<Task> getDailyTasks() => _sortByDifficulty(taskCatalog.where((t) => t.frequency == TaskFrequency.daily));
List<Task> getHabitTemplates() => _sortByDifficulty(taskCatalog.where((t) => t.frequency == TaskFrequency.habit));
List<Task> getWeeklyTasks() => _sortByDifficulty(taskCatalog.where((t) => t.frequency == TaskFrequency.weekly));

/// Get tasks by category, sorted by type → level.
List<Task> getTasksByCategory(TaskCategory category) => _sortByDifficulty(taskCatalog.where((t) => t.category == category));

/// Find task by id.
Task? findTask(String id) {
  try {
    return taskCatalog.firstWhere((t) => t.id == id);
  } catch (_) {
    return null;
  }
}
