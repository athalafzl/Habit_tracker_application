import '../../domain/entities/habit.dart';

class HabitModel extends Habit {
  const HabitModel({
    super.id,
    required super.habitName,
    required super.iconIndex,
    required super.colorIndex,
    required super.streak,
    required super.bestStreak,
    required super.isCompletedToday,
    required super.createdAt,
    required super.updatedAt,
  });

  factory HabitModel.fromMap(Map<String, dynamic> map) {
    return HabitModel(
      id: map['id'] as int?,
      habitName: map['habitName'] as String,
      iconIndex: map['iconIndex'] as int,
      colorIndex: map['colorIndex'] as int,
      streak: map['streak'] as int,
      bestStreak: map['bestStreak'] as int,
      isCompletedToday: (map['isCompletedToday'] as int) == 1,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'habitName': habitName,
      'iconIndex': iconIndex,
      'colorIndex': colorIndex,
      'streak': streak,
      'bestStreak': bestStreak,
      'isCompletedToday': isCompletedToday ? 1 : 0,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
