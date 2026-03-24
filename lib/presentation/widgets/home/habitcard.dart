import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:habit_tracker_app/presentation/controllers/add_controller.dart';
import 'package:habit_tracker_app/presentation/controllers/habit_controller.dart';
import 'package:habit_tracker_app/presentation/pages/add.dart';
import 'package:hugeicons/hugeicons.dart';

class HabitCard extends StatelessWidget {
  HabitCard({super.key, required this.controller});

  final HabitController controller;
  final AddController _addCtrl = Get.put(AddController());

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Obx(() {
        if (controller.habits.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                Container(
                  width: 100.w,
                  height: 100.h,
                  decoration: BoxDecoration(
                    color: Color(0xFFF0F4FF),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Center(
                    child: HugeIcon(
                      icon: HugeIcons.strokeRoundedTarget01,
                      color: Color(0xFF5B87FF),
                      size: 50.sp,
                    ),
                  ),
                ),
                SizedBox(height: 24),
                Text(
                  "No habits yet",
                  style: GoogleFonts.poppins(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Start building better habits today!",
                  style: GoogleFonts.inter(
                    fontSize: 15.sp,
                    color: Color(0xFF6A7282),
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.habits.length,
          itemBuilder: (context, index) {
            final habit = controller.habits[index];
            final id = habit.id ?? -1;
            final name = habit.habitName;
            final iconIdx = habit.iconIndex;
            final colorIdx = habit.colorIndex;
            final streak = habit.streak;
            final isCompleted = habit.isCompletedToday;

            final mainColor = _addCtrl.colors[colorIdx];

            return Column(
              children: [
                Card(
                  color: Theme.of(context).cardColor,
                  elevation: 1.5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(20.w),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Material(
                              elevation: 2,
                              borderRadius: BorderRadius.circular(12.r),
                              color: mainColor,
                              child: SizedBox(
                                width: 56.w,
                                height: 56.h,
                                child: Center(
                                  child: _addCtrl.icons[iconIdx](
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                spacing: 5,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    name,
                                    style: GoogleFonts.poppins(
                                      fontSize: 17.sp,
                                      fontWeight: FontWeight.w600,
                                      decoration: isCompleted
                                          ? TextDecoration.lineThrough
                                          : null,
                                      color: isCompleted
                                          ? Colors.grey
                                          : Theme.of(
                                              context,
                                            ).colorScheme.onSurface,
                                    ),
                                  ),
                                  Row(
                                    spacing: 4,
                                    children: [
                                      HugeIcon(
                                        icon: HugeIcons.strokeRoundedFire02,
                                        color: Colors.orange,
                                        size: 18.sp,
                                        strokeWidth: 1.6,
                                      ),
                                      Text(
                                        "$streak day streak",
                                        style: GoogleFonts.inter(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.orange,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: isCompleted
                                    ? const Color(0xFF10B981)
                                    : (Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? const Color(0xFF2A2A2A)
                                          : const Color(0xFFF9FAFB)),
                                borderRadius: BorderRadius.circular(
                                  isCompleted ? 20 : 8,
                                ),
                                border: Border.all(
                                  color: isCompleted
                                      ? Color(0xFF10B981)
                                      : (Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? Color(0xFF3A3A3A)
                                            : Color(0xFFE5E7EB)),
                                  width: 0.5.w,
                                ),
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(
                                    isCompleted ? 20 : 8,
                                  ),
                                  onTap: () {
                                    if (isCompleted) {
                                      controller.undoDone(id);
                                    } else {
                                      controller.markDone(id);
                                    }
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: isCompleted ? 14 : 10,
                                      vertical: isCompleted ? 6 : 10,
                                    ),
                                    child: isCompleted
                                        ? Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                Icons.check,
                                                color: Colors.white,
                                                size: 18.sp,
                                              ),
                                              SizedBox(width: 4),
                                              Text(
                                                "Done",
                                                style: GoogleFonts.inter(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ],
                                          )
                                        : Text(
                                            "Mark Done",
                                            style: GoogleFonts.inter(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w600,
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.onSurface,
                                            ),
                                          ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Divider(thickness: 0.5),
                        IntrinsicHeight(
                          child: Row(
                            children: [
                              Expanded(
                                child: TextButton.icon(
                                  onPressed: () {
                                    _addCtrl.loadForEdit(habit);
                                    Get.to(() => AddPage());
                                  },
                                  icon: Icon(
                                    Icons.edit_outlined,
                                    color: Color(0xFF5B87FF),
                                    size: 20.sp,
                                  ),
                                  label: Text(
                                    "Edit",
                                    style: GoogleFonts.inter(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF5B87FF),
                                    ),
                                  ),
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.symmetric(vertical: 14.h),
                                  ),
                                ),
                              ),
                              VerticalDivider(
                                thickness: 1,
                                color: Color(0xFFE5E7EB),
                              ),
                              Expanded(
                                child: TextButton.icon(
                                  onPressed: () {
                                    Get.defaultDialog(
                                      title: "Delete Habit",
                                      titlePadding: EdgeInsets.only(
                                        top: 20.h,
                                        bottom: 10.h,
                                      ),
                                      contentPadding: EdgeInsets.symmetric(
                                        horizontal: 20.w,
                                        vertical: 10.h,
                                      ),
                                      middleText:
                                          "Are you sure you want to delete '$name'? This action cannot be undone.",
                                      textCancel: "Cancel",
                                      textConfirm: "Delete",
                                      confirmTextColor: Colors.white,
                                      buttonColor: Colors.red,
                                      cancelTextColor: Colors.black,
                                      onConfirm: () {
                                        controller.deleteHabit(id);
                                        Get.back();
                                      },
                                    );
                                  },
                                  icon: Icon(
                                    Icons.delete_outline,
                                    color: Color(0xFFFF0000),
                                    size: 20.sp,
                                  ),
                                  label: Text(
                                    "Delete",
                                    style: GoogleFonts.inter(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFFFF0000),
                                    ),
                                  ),
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.symmetric(vertical: 14.h),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
              ],
            );
          },
        );
      }),
    );
  }
}
