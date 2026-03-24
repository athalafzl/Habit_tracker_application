import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:habit_tracker_app/presentation/controllers/habit_controller.dart';
import 'package:hugeicons/hugeicons.dart';

class HistoryStreak extends StatelessWidget {
  HistoryStreak({
    super.key,
  });

  final HabitController habitController = Get.find<HabitController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.r),
        gradient: LinearGradient(
          colors: [
            Color(0xFFFF9F43),
            Color(0xFFFFB366),
            Color(0xFFFFC68A),
          ],
          stops: [0.0, 0.5, 1.0],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(15.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Material(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    color: Colors.white30,
                    child: SizedBox(
                      width: 44.w,
                      height: 44.h,
                      child: Padding(
                        padding: EdgeInsets.all(8.w),
                        child: HugeIcon(
                          icon: HugeIcons.strokeRoundedFire02,
                          color: Colors.white,
                          size: 26.sp,
                          strokeWidth: 1.4,
                        ),
                      ),
                    ),
                  ),
                  Text(
                    "Current Highest Streak",
                    style: GoogleFonts.poppins(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Obx(() {
              int highestCurrent = 0;
              for (var habit in habitController.habits) {
                int streak = habit.streak;
                if (streak > highestCurrent) highestCurrent = streak;
              }
              
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 2,
                children: [
                  Text(
                    "$highestCurrent",
                    style: GoogleFonts.poppins(
                      fontSize: 56.sp,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  Column(
                    children: [
                      SizedBox(height: 20),
                      Text(
                        "days",
                        style: GoogleFonts.inter(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              );
            }),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(width: 20),
                Text(
                  "Start your streak today! 💪",
                  style: GoogleFonts.inter(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
