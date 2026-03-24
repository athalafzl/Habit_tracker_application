import '../entities/habit.dart';

abstract class HabitRepository {
  Future<List<Habit>> getHabits();
  Future<void> addHabit(Habit habit);
  Future<void> updateHabit(Habit habit);
  Future<void> deleteHabit(int id);
  Future<void> markDone(int id);
  Future<void> undoDone(int id);
  Future<void> resetAllHabits();
  Future<void> resetDailyCompletion();

  // Stats
  Future<int> getTotalHabits();
  Future<int> getCompletedTodayCount();
  Future<int> getTotalCompletions();
  Future<int> getActiveDaysThisMonth();
  Future<int> getOverallBestStreak();

  // History / Calendar
  Future<List<String>> getCompletionDatesForHabit(int id);
  Future<List<String>> getAllCompletionDates();
}
