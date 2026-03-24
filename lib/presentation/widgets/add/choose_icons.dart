import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:habit_tracker_app/presentation/controllers/settings_controller.dart';
import '../../controllers/add_controller.dart';

class ChooseIcons extends StatelessWidget {
  const ChooseIcons({
    super.key,
    required this.controller,
    required this.settingsController,
  });

  final AddController controller;
  final SettingsController settingsController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 15,
      children: [
        Text(
          "Choose Icon",
          style: GoogleFonts.inter(fontSize: 16.sp, fontWeight: FontWeight.w600),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.icons.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            return Obx(() {
              final isSelected = controller.selectedIndex.value == index;

              return GestureDetector(
                onTap: () => controller.select(index),
                child: Container(
                  decoration: BoxDecoration(
                    color: settingsController.switchMode.value
                        ? Color(0xFF1E1E1E)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: isSelected
                          ? Color(0xFF4F7CFF)
                          : settingsController.switchMode.value
                          ? Colors.white
                          : Colors.transparent,
                      width: 2.w,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: controller.icons[index](
                      color: isSelected
                          ? Color(0xFF4F7CFF)
                          : settingsController.switchMode.value
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                ),
              );
            });
          },
        ),
      ],
    );
  }
}
