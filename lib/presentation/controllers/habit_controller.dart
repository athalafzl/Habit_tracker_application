import 'package:get/get.dart';
import '../../domain/entities/habit.dart';
import '../../domain/usecases/habit_usecases.dart';

class HabitController extends GetxController {
  final HabitUseCases _usecases = Get.find<HabitUseCases>();

  // Reactive habit list
  RxList<Habit> habits = <Habit>[].obs;

  // Stats
  RxInt completedToday = 0.obs;
  RxInt totalHabits = 0.obs;
  RxInt totalCompletions = 0.obs;

  // History stats
  RxInt activeDaysThisMonth = 0.obs;
  RxInt overallBestStreak = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadHabits();
  }

  /// Load semua habit dari UseCases
  Future<void> loadHabits() async {
    final data = await _usecases.getHabits();
    habits.value = data;
    await loadStats();
  }

  /// Load semua stats
  Future<void> loadStats() async {
    totalHabits.value = await _usecases.getTotalHabits();
    completedToday.value = await _usecases.getCompletedTodayCount();
    totalCompletions.value = await _usecases.getTotalCompletions();
    activeDaysThisMonth.value = await _usecases.getActiveDaysThisMonth();
    overallBestStreak.value = await _usecases.getOverallBestStreak();
  }

  /// Tambah habit baru
  Future<void> addHabit({
    required String name,
    required int iconIdx,
    required int colorIdx,
  }) async {
    final newHabit = Habit(
      habitName: name,
      iconIndex: iconIdx,
      colorIndex: colorIdx,
      streak: 0,
      bestStreak: 0,
      isCompletedToday: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    await _usecases.addHabit(newHabit);
    await loadHabits();
  }

  /// Update habit
  Future<void> updateHabit({
    required int id,
    required String name,
    required int iconIdx,
    required int colorIdx,
    required Habit oldHabit,
  }) async {
    final updatedHabit = Habit(
      id: id,
      habitName: name,
      iconIndex: iconIdx,
      colorIndex: colorIdx,
      streak: oldHabit.streak,
      bestStreak: oldHabit.bestStreak,
      isCompletedToday: oldHabit.isCompletedToday,
      createdAt: oldHabit.createdAt,
      updatedAt: DateTime.now(),
    );
    await _usecases.updateHabit(updatedHabit);
    await loadHabits();
  }

  /// Hapus satu habit
  Future<void> deleteHabit(int id) async {
    await _usecases.deleteHabit(id);
    await loadHabits();
  }

  /// Mark habit sebagai done hari ini
  Future<void> markDone(int id) async {
    await _usecases.markDone(id);
    await loadHabits();
  }

  /// Undo mark done
  Future<void> undoDone(int id) async {
    await _usecases.undoDone(id);
    await loadHabits();
  }

  /// Reset semua habits (Settings)
  Future<void> resetAll() async {
    await _usecases.resetAllHabits();
    await loadHabits();
  }
}
