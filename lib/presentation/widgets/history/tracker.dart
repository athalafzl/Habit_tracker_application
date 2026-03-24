import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:habit_tracker_app/presentation/controllers/habit_controller.dart';
import 'package:hugeicons/hugeicons.dart';

class Tracker extends StatelessWidget {
  Tracker({
    super.key,
  });

  final HabitController habitController = Get.find<HabitController>();

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        // Month
        Expanded(
          child: Card(
            color: Theme.of(context).cardColor,
            elevation: 1.5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.r),
            ),
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Material(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    color: Colors.white30,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: Color(0xFF4F7CFF).withAlpha(40),
                      ),
                      width: 42.w,
                      height: 42.h,
                      child: Padding(
                        padding: EdgeInsets.all(10.w),
                        child: HugeIcon(
                          icon: HugeIcons.strokeRoundedCalendar04,
                          color: Color(0xFF4F7CFF),
                          strokeWidth: 2,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "This Month",
                    style: GoogleFonts.inter(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6A7282),
                    ),
                  ),
                  SizedBox(height: 5),
                  Obx(() => Text(
                    "${habitController.activeDaysThisMonth.value}",
                    style: GoogleFonts.poppins(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w800,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  )),
                  Text(
                    "days active",
                    style: GoogleFonts.poppins(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF99A1AF),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Best streak
        Expanded(
          child: Card(
            color: Theme.of(context).cardColor,
            elevation: 1.5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.r),
            ),
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Material(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    color: Colors.white30,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: Color(0xFF9B59B6).withAlpha(40),
                      ),
                      width: 42.w,
                      height: 42.h,
                      child: Padding(
                        padding: EdgeInsets.all(10.w),
                        child: HugeIcon(
                          icon: HugeIcons.strokeRoundedTradeUp,
                          color: Color(0xFF9B59B6),
                          strokeWidth: 2,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Best Streak",
                    style: GoogleFonts.inter(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6A7282),
                    ),
                  ),
                  SizedBox(height: 5),
                  Obx(() => Text(
                    "${habitController.overallBestStreak.value}",
                    style: GoogleFonts.poppins(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w800,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  )),
                  Text(
                    "days in a row",
                    style: GoogleFonts.poppins(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF99A1AF),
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
