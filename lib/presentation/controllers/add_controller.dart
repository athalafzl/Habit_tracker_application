import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:habit_tracker_app/presentation/controllers/habit_controller.dart';
import 'package:habit_tracker_app/domain/entities/habit.dart';
import 'package:hugeicons/hugeicons.dart';

class AddController extends GetxController {
  RxInt selectedIndex = (-1).obs;
  RxInt selectColors = 0.obs;
  RxString habitName = "".obs;
  Habit? _oldHabit;

  bool get isFormValid => habitName.value.trim().isNotEmpty && selectedIndex.value >= 0;

  final List<Widget Function({Color? color})> icons = [
    ({Color? color}) => Icon(Icons.water_drop_outlined, color: color, size: 30),
    ({Color? color}) => Icon(Icons.book_outlined, color: color, size: 30),
    ({Color? color}) =>
        Icon(Icons.fitness_center_rounded, color: color, size: 30),
    ({Color? color}) => Icon(Icons.coffee, color: color, size: 30),
    ({Color? color}) => Icon(Icons.nightlight_outlined, color: color, size: 30),
    ({Color? color}) => Icon(Icons.favorite_border, color: color, size: 30),
    ({Color? color}) => HugeIcon(
      icon: HugeIcons.strokeRoundedSpoonAndFork,
      color: color ?? Colors.black,
      size: 30.sp,
    ),
    ({Color? color}) => HugeIcon(
      icon: HugeIcons.strokeRoundedAiBrain01,
      color: color ?? Colors.black,
      size: 30.sp,
    ),
    ({Color? color}) =>
        Icon(Icons.insert_emoticon_outlined, color: color, size: 30),
    ({Color? color}) =>
        Icon(Icons.star_outline_rounded, color: color, size: 30),
    ({Color? color}) => Icon(Icons.music_note_outlined, color: color, size: 30),
    ({Color? color}) => Icon(Icons.camera_alt_outlined, color: color, size: 30),
  ];

  void select(int index) {
    selectedIndex.value = index;
  }

  final List<Color> colors = [
    Color(0xFF4F7CFF),
    Color(0xFF9B59B6),
    Color(0xFFE74C3C),
    Color(0xFFF39C12),
    Color(0xFF3498DB),
    Color(0xFF1ABC9C),
    Color(0xFFE91E63),
    Color(0xFFFF5722),
  ];

  RxInt editingId = (-1).obs;

  void selectColor(int index) {
    selectColors.value = index;
  }

  /// Load data habit yang ada untuk diisi ke form Edit
  void loadForEdit(Habit habit) {
    editingId.value = habit.id ?? -1;
    habitName.value = habit.habitName;
    selectedIndex.value = habit.iconIndex;
    selectColors.value = habit.colorIndex;
    _oldHabit = habit;
  }

  /// Simpan habit ke database via HabitController
  Future<void> saveHabit() async {
    if (!isFormValid) return;

    final habitController = Get.find<HabitController>();
    
    if (editingId.value == -1) {
      await habitController.addHabit(
        name: habitName.value.trim(),
        iconIdx: selectedIndex.value,
        colorIdx: selectColors.value,
      );
    } else {
      if (_oldHabit == null) return;
      await habitController.updateHabit(
        id: editingId.value,
        name: habitName.value.trim(),
        iconIdx: selectedIndex.value,
        colorIdx: selectColors.value,
        oldHabit: _oldHabit!,
      );
    }

    resetForm();
  }

  /// Reset form setelah save / edit
  void resetForm() {
    habitName.value = "";
    selectedIndex.value = -1;
    selectColors.value = 0;
    editingId.value = -1;
    _oldHabit = null;
  }
}
