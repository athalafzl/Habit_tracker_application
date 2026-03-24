import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:habit_tracker_app/presentation/controllers/habit_controller.dart';
import 'package:habit_tracker_app/presentation/controllers/settings_controller.dart';
import 'package:hugeicons/hugeicons.dart';

class DataManage extends StatelessWidget {
  DataManage({
    super.key,
    required this.controller,
  });

  final SettingsController controller;
  final HabitController habitController = Get.find<HabitController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Data Management",
          style: GoogleFonts.poppins(
            fontSize: 17.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        Obx(() {
          int totalHabits = habitController.totalHabits.value;
          int totalCompletions = habitController.totalCompletions.value;

          return Container(
            height: 180.h,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: const Color(0xFFDBEAFE).withValues(alpha: 0.5),
                width: 1.w,
              ),
              gradient: LinearGradient(
                colors: controller.switchMode.value
                    ? [const Color(0xFF1E1E1E), const Color(0xFF1E1E1E)]
                    : [const Color(0xFFEFF6FF), const Color(0xFFFAF5FF)],
                stops: const [1.0, 1.0],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 25.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 15,
                children: [
                  Center(
                    child: Row(
                      spacing: 10,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Material(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              12,
                            ),
                          ),
                          color: Colors.white,
                          child: SizedBox(
                            width: 44.w,
                            height: 44.h,
                            child: Padding(
                              padding: EdgeInsets.all(10.w),
                              child: HugeIcon(
                                icon: HugeIcons.strokeRoundedShield01,
                                color: const Color(0xFF4F7CFF),
                                size: 22.sp,
                                strokeWidth: 2.3,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Your Data",
                                style: GoogleFonts.poppins(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: controller.switchMode.value
                                      ? Colors.white
                                      : const Color(0xFF101828),
                                ),
                              ),
                              Text(
                                "Stored locally on your device",
                                style: GoogleFonts.inter(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.normal,
                                  color: const Color(0xFF4A5565),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 72.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14.r),
                            border: controller.switchMode.value
                                ? Border.all(
                                    color: Colors.white.withValues(
                                      alpha: 0.5,
                                    ),
                                    width: 1.w,
                                  )
                                : null,
                            color: controller.switchMode.value
                                ? const Color(0xFF1E1E1E)
                                : Colors.white.withValues(
                                    alpha: 0.5,
                                  ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '$totalHabits',
                                style: GoogleFonts.poppins(
                                  color: controller.switchMode.value
                                      ? Colors.white
                                      : const Color(0xFF101828),
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Total Habits',
                                style: GoogleFonts.inter(
                                  color: const Color(0xFF4A5565),
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Container(
                          height: 72.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14.r),
                            border: controller.switchMode.value
                                ? Border.all(
                                    color: Colors.white.withValues(
                                      alpha: 0.5,
                                    ),
                                    width: 1.0.w,
                                  )
                                : null,
                            color: controller.switchMode.value
                                ? const Color(0xFF1E1E1E)
                                : Colors.white.withValues(
                                    alpha: 0.5,
                                  ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '$totalCompletions',
                                style: GoogleFonts.poppins(
                                  color: controller.switchMode.value
                                      ? Colors.white
                                      : const Color(0xFF101828),
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Completions',
                                style: GoogleFonts.inter(
                                  color: const Color(0xFF4A5565),
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
        InkWell(
          onTap: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text(
                  "Reset All Habits",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                content: const Text(
                  "Are you sure you want to reset all habits? This action cannot be undone.",
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      "Cancel",
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF6A7282),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      habitController.resetAll();
                      Navigator.pop(context);
                      Get.snackbar(
                        "Success",
                        "All habits have been reset.",
                        snackPosition: SnackPosition.TOP,
                        backgroundColor: Colors.red,
                        colorText: Colors.white,
                        margin: EdgeInsets.all(16.w),
                        borderRadius: 12,
                      );
                    },
                    child: Text(
                      "Reset",
                      style: GoogleFonts.poppins(
                        color: const Color(0xFFFB2C36),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
          borderRadius: BorderRadius.circular(20.r),
          child: Card(
            color: Theme.of(context).cardColor,
            elevation: 1.0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.r),
            ),
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Row(
                spacing: 15,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: const Color(0xFFFEF2F2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: 0.05,
                          ),
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    width: 48.w,
                    height: 48.h,
                    child: Center(
                      child: AnimatedSwitcher(
                        duration: const Duration(
                          milliseconds: 300,
                        ),
                        transitionBuilder: (child, animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: ScaleTransition(
                              scale: animation,
                              child: child,
                            ),
                          );
                        },
                        child: HugeIcon(
                          key: ValueKey<bool>(
                            controller.switchMode.value,
                          ),
                          icon: HugeIcons.strokeRoundedDelete02,
                          color: const Color(0xFFFB2C36),
                          size: 22.sp,
                          strokeWidth: 2.5,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Reset All Habits",
                          style: GoogleFonts.poppins(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurface,
                          ),
                        ),
                        Text(
                          "Clear all habit data permanently",
                          style: GoogleFonts.inter(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF6A7282),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
