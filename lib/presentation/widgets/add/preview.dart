import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../controllers/add_controller.dart';

class Preview extends StatelessWidget {
  const Preview({super.key, required this.controller});

  final AddController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 15,
      children: [
        Text(
          "Preview",
          style: GoogleFonts.inter(fontSize: 16.sp, fontWeight: FontWeight.w600),
        ),
        Card(
          color: Theme.of(context).cardColor,
          elevation: 1.5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: Obx(() {
              final selectedColor =
                  controller.colors[controller.selectColors.value];
              return Row(
                children: [
                  Material(
                    elevation: 2,
                    borderRadius: BorderRadius.circular(12.r),
                    color: selectedColor,
                    child: SizedBox(
                      width: 56.w,
                      height: 56.h,
                      child: Center(
                        child: controller.selectedIndex.value >= 0
                            ? controller.icons[controller.selectedIndex.value](
                                color: Colors.white,
                              )
                            : Icon(Icons.add, color: Colors.white, size: 30),
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          controller.habitName.value.isEmpty
                              ? "Your Habit Name"
                              : controller.habitName.value,
                          style: GoogleFonts.poppins(
                            fontSize: 17.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            HugeIcon(
                              icon: HugeIcons.strokeRoundedFire02,
                              color: Colors.orange,
                              size: 18.sp,
                              strokeWidth: 1.6,
                            ),
                            SizedBox(width: 4),
                            Text(
                              "0 day streak",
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
                ],
              );
            }),
          ),
        ),
      ],
    );
  }
}
