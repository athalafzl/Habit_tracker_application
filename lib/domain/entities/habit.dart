class Habit {
  final int? id;
  final String habitName;
  final int iconIndex;
  final int colorIndex;
  final int streak;
  final int bestStreak;
  final bool isCompletedToday;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Habit({
    this.id,
    required this.habitName,
    required this.iconIndex,
    required this.colorIndex,
    required this.streak,
    required this.bestStreak,
    required this.isCompletedToday,
    required this.createdAt,
    required this.updatedAt,
  });
}
