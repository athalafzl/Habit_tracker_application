import '../../domain/entities/habit.dart';
import '../../domain/repositories/habit_repository.dart';
import '../datasources/local_database.dart';
import '../models/habit_model.dart';

class HabitRepositoryImpl implements HabitRepository {
  final DatabaseInstance localDatabase;

  HabitRepositoryImpl(this.localDatabase);

  @override
  Future<List<Habit>> getHabits() async {
    final habitsMap = await localDatabase.getAllHabits();
    return habitsMap.map((map) => HabitModel.fromMap(map)).toList();
  }

  @override
  Future<void> addHabit(Habit habit) async {
    final model = HabitModel(
      habitName: habit.habitName,
      iconIndex: habit.iconIndex,
      colorIndex: habit.colorIndex,
      streak: habit.streak,
      bestStreak: habit.bestStreak,
      isCompletedToday: habit.isCompletedToday,
      createdAt: habit.createdAt,
      updatedAt: habit.updatedAt,
    );
    await localDatabase.insertHabit(model.toMap());
  }

  @override
  Future<void> updateHabit(Habit habit) async {
    if (habit.id == null) return;
    final model = HabitModel(
      id: habit.id,
      habitName: habit.habitName,
      iconIndex: habit.iconIndex,
      colorIndex: habit.colorIndex,
      streak: habit.streak,
      bestStreak: habit.bestStreak,
      isCompletedToday: habit.isCompletedToday,
      createdAt: habit.createdAt,
      updatedAt: habit.updatedAt,
    );
    await localDatabase.updateHabit(habit.id!, model.toMap());
  }

  @override
  Future<void> deleteHabit(int id) async {
    await localDatabase.deleteHabit(id);
  }

  @override
  Future<void> markDone(int id) async {
    await localDatabase.markHabitDone(id);
  }

  @override
  Future<void> undoDone(int id) async {
    await localDatabase.undoMarkDone(id);
  }

  @override
  Future<void> resetAllHabits() async {
    await localDatabase.deleteAllHabits();
  }

  @override
  Future<void> resetDailyCompletion() async {
    await localDatabase.resetDailyCompletion();
  }

  @override
  Future<int> getTotalHabits() => localDatabase.getTotalHabits();

  @override
  Future<int> getCompletedTodayCount() => localDatabase.getCompletedTodayCount();

  @override
  Future<int> getTotalCompletions() => localDatabase.getTotalCompletions();

  @override
  Future<int> getActiveDaysThisMonth() => localDatabase.getActiveDaysThisMonth();

  @override
  Future<int> getOverallBestStreak() => localDatabase.getOverallBestStreak();

  @override
  Future<List<String>> getCompletionDatesForHabit(int id) => localDatabase.getCompletionDatesForHabit(id);

  @override
  Future<List<String>> getAllCompletionDates() => localDatabase.getAllCompletionDates();
}
