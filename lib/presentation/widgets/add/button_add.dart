import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:habit_tracker_app/presentation/controllers/add_controller.dart';
import 'package:hugeicons/hugeicons.dart';

class ButtonAdd extends StatelessWidget {
  const ButtonAdd({super.key, required this.controller});

  final AddController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isValid = controller.isFormValid;
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isValid
                ? [Color(0xFF5985FF), Color(0xFF5B87FF)]
                : [Color(0xFFD1D5DC), Color(0xFFD1D5DC)],
            stops: [0.0, 1.0],
          ),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          onPressed: isValid
              ? () async {
                  bool isEditing = controller.editingId.value != -1;
                  await controller.saveHabit();
                  if (context.mounted) {
                    Get.back();
                    Get.snackbar(
                      "Berhasil",
                      isEditing
                          ? "Habit berhasil diperbarui! 🎉"
                          : "Habit baru telah ditambahkan! 🎉",
                      snackPosition: SnackPosition.TOP,
                      backgroundColor: Color(0xFF5985FF),
                      colorText: Colors.white,
                      margin: EdgeInsets.all(16.w),
                      borderRadius: 12,
                      duration: Duration(seconds: 2),
                    );
                  }
                }
              : null,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 16.0.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 5,
              children: [
                HugeIcon(
                  icon: controller.editingId.value != -1
                      ? HugeIcons.strokeRoundedEdit02
                      : HugeIcons.strokeRoundedGoogleGemini,
                  size: 20.sp,
                  color: Colors.white,
                  strokeWidth: 2.0,
                ),
                Text(
                  controller.editingId.value != -1
                      ? "Update Habit"
                      : "Create Habit",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
