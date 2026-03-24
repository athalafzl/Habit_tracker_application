import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../controllers/settings_controller.dart';

class ThemeSwitch extends StatelessWidget {
  const ThemeSwitch({super.key, required this.controller});

  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Text(
          "Preferences",
          style: GoogleFonts.poppins(fontSize: 17.sp, fontWeight: FontWeight.bold),
        ),
        Card(
          color: Theme.of(context).cardColor,
          elevation: 1.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.r),
          ),
          child: Padding(
            padding: EdgeInsetsGeometry.all(20.w),
            child: Row(
              spacing: 15,
              children: [
                Obx(
                  () => AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: controller.switchMode.value
                          ? Color(0xFF2A2A2A)
                          : Color(0xFFF3F4F6),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 2,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    width: 48.w,
                    height: 48.h,
                    child: Center(
                      child: AnimatedSwitcher(
                        duration: Duration(milliseconds: 300),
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
                          key: ValueKey<bool>(controller.switchMode.value),
                          icon: controller.switchMode.value
                              ? HugeIcons.strokeRoundedMoon02
                              : HugeIcons.strokeRoundedSun03,
                          color: controller.switchMode.value
                              ? Colors.white
                              : Color(0xFF364153),
                          size: 22.sp,
                          strokeWidth: 2.5,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Dark Mode",
                        style: GoogleFonts.poppins(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      Text(
                        "Switch to dark theme",
                        style: GoogleFonts.inter(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF6A7282),
                        ),
                      ),
                    ],
                  ),
                ),
                Obx(
                  () => CupertinoSwitch(
                    value: controller.switchMode.value,
                    onChanged: (value) {
                      controller.switchMode.value = value;
                      Get.changeThemeMode(
                        controller.switchMode.value
                            ? ThemeMode.dark
                            : ThemeMode.light,
                      );
                    },
                    activeTrackColor: Color(0xFF4F7CFF),
                    inactiveTrackColor: Color(0xFFE5E7EB),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
