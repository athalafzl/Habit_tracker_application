import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:habit_tracker_app/presentation/controllers/habit_controller.dart';
import 'package:hugeicons/hugeicons.dart';

class ProgresCard extends StatelessWidget {
  const ProgresCard({super.key, required this.controller});

  final HabitController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      int total = controller.totalHabits.value;
      int completed = controller.completedToday.value;
      double progress = total == 0 ? 0.0 : completed / total;
      int percentage = (progress * 100).toInt();

      return Container(
        height: 180.h,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30.r),
          gradient: LinearGradient(
            colors: [
              Color(0xFF4F7CFF),
              Color(0xFF7B9FFF),
              Color(0xFF5B87FF),
              Color(0xFF7B9FFF),
            ],
            stops: [0.0, 1.0, 0.5, 1.0],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(25.w),
          child: Column(
            spacing: 10,
            children: [
              Row(
                spacing: 10,
                children: [
                  HugeIcon(
                    icon: HugeIcons.strokeRoundedProgress04,
                    size: 20.0.sp,
                    color: Colors.white,
                    strokeWidth: 1.5,
                  ),
                  Text(
                    "Today's Progress",
                    style: GoogleFonts.inter(
                      color: Color(0xFFFFFFFF),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Row(
                spacing: 10,
                children: [
                  Text(
                    "$completed",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 36.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    "/ $total",
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Column(
                          children: [
                            Text(
                              "$percentage%",
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 28.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "complete",
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: Container(
                  width: double.infinity,
                  height: 10.h,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: progress,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
