/// Data model returned by the `suggestHabits` Cloud Function.
class HabitSuggestion {
  final String taskId;
  final String title;
  final String description;
  final String? icon;
  final String category;
  final int habitTarget;
  final int rewardCoins;
  final int rewardExp;

  const HabitSuggestion({
    required this.taskId,
    required this.title,
    required this.description,
    this.icon,
    required this.category,
    required this.habitTarget,
    required this.rewardCoins,
    required this.rewardExp,
  });

  factory HabitSuggestion.fromMap(Map<String, dynamic> map) {
    return HabitSuggestion(
      taskId: map['taskId'] as String,
      title: map['title'] as String,
      description: (map['description'] as String?) ?? '',
      icon: map['icon'] as String?,
      category: map['category'] as String,
      habitTarget: (map['habitTarget'] as num?)?.toInt() ?? 21,
      rewardCoins: (map['rewardCoins'] as num?)?.toInt() ?? 0,
      rewardExp: (map['rewardExp'] as num?)?.toInt() ?? 0,
    );
  }
}
