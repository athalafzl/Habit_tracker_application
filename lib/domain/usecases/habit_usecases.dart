import '../entities/habit.dart';
import '../repositories/habit_repository.dart';

class HabitUseCases {
  final HabitRepository repository;

  HabitUseCases(this.repository);

  // CRUD
  Future<List<Habit>> getHabits() => repository.getHabits();
  
  Future<void> addHabit(Habit habit) => repository.addHabit(habit);
  
  Future<void> updateHabit(Habit habit) => repository.updateHabit(habit);
  
  Future<void> deleteHabit(int id) => repository.deleteHabit(id);
  
  Future<void> markDone(int id) => repository.markDone(id);
  
  Future<void> undoDone(int id) => repository.undoDone(id);
  
  Future<void> resetAllHabits() => repository.resetAllHabits();
  
  Future<void> resetDailyCompletion() => repository.resetDailyCompletion();

  // Stats
  Future<int> getTotalHabits() => repository.getTotalHabits();
  
  Future<int> getCompletedTodayCount() => repository.getCompletedTodayCount();
  
  Future<int> getTotalCompletions() => repository.getTotalCompletions();
  
  Future<int> getActiveDaysThisMonth() => repository.getActiveDaysThisMonth();
  
  Future<int> getOverallBestStreak() => repository.getOverallBestStreak();

  // Calendar
  Future<List<String>> getCompletionDatesForHabit(int id) => repository.getCompletionDatesForHabit(id);
  
  Future<List<String>> getAllCompletionDates() => repository.getAllCompletionDates();
}
