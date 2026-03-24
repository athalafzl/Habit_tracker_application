import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseInstance {
  final String _databaseName = 'habit_tracker.db';
  final int _databaseVersion = 1;

  final String habitTable = 'habits';
  final String habitId = 'id';
  final String habitName = 'habitName';
  final String iconIndex = 'iconIndex';
  final String colorIndex = 'colorIndex';
  final String streak = 'streak';
  final String bestStreak = 'bestStreak';
  final String isCompletedToday = 'isCompletedToday';
  final String createdAt = 'created_at';
  final String updateAt = 'updated_at';

  final String completionTable = 'habit_completions';
  final String completionId = 'id';
  final String completionHabitId = 'habitId';
  final String completedDate = 'completedDate';

  Database? _database;

  Future<Database> database() async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, _databaseName);
    return openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $habitTable (
        $habitId INTEGER PRIMARY KEY AUTOINCREMENT,
        $habitName TEXT NOT NULL,
        $iconIndex INTEGER NOT NULL,
        $colorIndex INTEGER NOT NULL,
        $streak INTEGER NOT NULL DEFAULT 0,
        $bestStreak INTEGER NOT NULL DEFAULT 0,
        $isCompletedToday INTEGER NOT NULL DEFAULT 0,
        $createdAt TEXT NOT NULL,
        $updateAt TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE $completionTable (
        $completionId INTEGER PRIMARY KEY AUTOINCREMENT,
        $completionHabitId INTEGER NOT NULL,
        $completedDate TEXT NOT NULL,
        FOREIGN KEY ($completionHabitId) REFERENCES $habitTable ($habitId) ON DELETE CASCADE
      )
    ''');
  }

  Future<int> insertHabit(Map<String, dynamic> row) async {
    final db = await database();
    String now = DateTime.now().toIso8601String();
    row[createdAt] = now;
    row[updateAt] = now;
    row[streak] = 0;
    row[bestStreak] = 0;
    row[isCompletedToday] = 0;
    return await db.insert(habitTable, row);
  }

  Future<List<Map<String, dynamic>>> getAllHabits() async {
    final db = await database();
    return await db.query(habitTable, orderBy: '$createdAt DESC');
  }

  Future<int> updateHabit(int id, Map<String, dynamic> row) async {
    final db = await database();
    row[updateAt] = DateTime.now().toIso8601String();
    return await db.update(
      habitTable,
      row,
      where: '$habitId = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteHabit(int id) async {
    final db = await database();
    await db.delete(completionTable, where: '$completionHabitId = ?', whereArgs: [id]);
    return await db.delete(habitTable, where: '$habitId = ?', whereArgs: [id]);
  }

  Future<void> deleteAllHabits() async {
    final db = await database();
    await db.delete(completionTable);
    await db.delete(habitTable);
  }

  Future<void> markHabitDone(int id) async {
    final db = await database();
    String today = _todayString();

    final existing = await db.query(
      completionTable,
      where: '$completionHabitId = ? AND $completedDate = ?',
      whereArgs: [id, today],
    );

    if (existing.isEmpty) {
      await db.insert(completionTable, {
        completionHabitId: id,
        completedDate: today,
      });

      await _recalculateStreaks(db, id);

      await db.update(
        habitTable,
        {
          isCompletedToday: 1,
          updateAt: DateTime.now().toIso8601String(),
        },
        where: '$habitId = ?',
        whereArgs: [id],
      );
    }
  }

  Future<void> undoMarkDone(int id) async {
    final db = await database();
    String today = _todayString();

    await db.delete(
      completionTable,
      where: '$completionHabitId = ? AND $completedDate = ?',
      whereArgs: [id, today],
    );

    await _recalculateStreaks(db, id);

    await db.update(
      habitTable,
      {
        isCompletedToday: 0,
        updateAt: DateTime.now().toIso8601String(),
      },
      where: '$habitId = ?',
      whereArgs: [id],
    );
  }

  Future<void> _recalculateStreaks(Database db, int id) async {
    final completions = await db.query(
      completionTable,
      columns: [completedDate],
      where: '$completionHabitId = ?',
      whereArgs: [id],
      orderBy: '$completedDate DESC',
    );

    int currStreak = 0;
    int maxStreak = 0;

    if (completions.isNotEmpty) {
      List<DateTime> dates = completions
          .map((row) => DateTime.parse(row[completedDate] as String))
          .toList();

      int tempStreak = 1;
      maxStreak = 1;
      for (int i = 0; i < dates.length - 1; i++) {
        final diff = dates[i].difference(dates[i + 1]).inDays;
        if (diff == 1) {
          tempStreak++;
          if (tempStreak > maxStreak) maxStreak = tempStreak;
        } else if (diff > 1) {
          tempStreak = 1;
        }
      }

      DateTime today = DateTime.parse(_todayString());
      DateTime yesterday = today.subtract(const Duration(days: 1));

      if (dates[0] == today || dates[0] == yesterday) {
        currStreak = 1;
        for (int i = 0; i < dates.length - 1; i++) {
          final diff = dates[i].difference(dates[i + 1]).inDays;
          if (diff == 1) {
            currStreak++;
          } else if (diff > 1) {
            break;
          }
        }
      }
    }

    await db.update(
      habitTable,
      {
        streak: currStreak,
        bestStreak: maxStreak,
      },
      where: '$habitId = ?',
      whereArgs: [id],
    );
  }

  Future<void> resetDailyCompletion() async {
    final db = await database();
    await db.update(habitTable, {isCompletedToday: 0});
  }

  Future<int> getTotalHabits() async {
    final db = await database();
    final result = await db.rawQuery('SELECT COUNT(*) as count FROM $habitTable');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> getCompletedTodayCount() async {
    final db = await database();
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM $habitTable WHERE $isCompletedToday = 1',
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> getTotalCompletions() async {
    final db = await database();
    final result = await db.rawQuery('SELECT COUNT(*) as count FROM $completionTable');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<List<String>> getCompletionDatesForHabit(int id) async {
    final db = await database();
    final result = await db.query(
      completionTable,
      columns: [completedDate],
      where: '$completionHabitId = ?',
      whereArgs: [id],
      orderBy: '$completedDate DESC',
    );
    return result.map((row) => row[completedDate] as String).toList();
  }

  Future<int> getActiveDaysThisMonth() async {
    final db = await database();
    final now = DateTime.now();
    final monthStart = '${now.year}-${now.month.toString().padLeft(2, '0')}-01';
    final nextMonth = now.month == 12
        ? '${now.year + 1}-01-01'
        : '${now.year}-${(now.month + 1).toString().padLeft(2, '0')}-01';

    final result = await db.rawQuery(
      'SELECT COUNT(DISTINCT $completedDate) as count FROM $completionTable '
      'WHERE $completedDate >= ? AND $completedDate < ?',
      [monthStart, nextMonth],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> getOverallBestStreak() async {
    final db = await database();
    final result = await db.rawQuery(
      'SELECT MAX($bestStreak) as maxStreak FROM $habitTable',
    );
    if (result.isNotEmpty && result.first['maxStreak'] != null) {
      return result.first['maxStreak'] as int;
    }
    return 0;
  }

  Future<List<String>> getAllCompletionDates() async {
    final db = await database();
    final result = await db.query(
      completionTable,
      columns: [completedDate],
      distinct: true,
      orderBy: '$completedDate DESC',
    );
    return result.map((row) => row[completedDate] as String).toList();
  }

  String _todayString() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }
}