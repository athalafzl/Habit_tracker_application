import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:habit_tracker_app/presentation/controllers/add_controller.dart';

class AddTitle extends StatelessWidget {
  const AddTitle({super.key});

  @override
  Widget build(BuildContext context) {
    final AddController controller = Get.find<AddController>();

    return Obx(() {
      bool isEditing = controller.editingId.value != -1;
      return Column(
        spacing: 5,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isEditing ? "Edit Habit" : "Create Habit",
            style: GoogleFonts.poppins(
              fontSize: 32.sp,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          Text(
            isEditing
                ? "Update your habit settings"
                : "Customize your new habit",
            style: GoogleFonts.poppins(fontSize: 15.sp, color: Color(0xFF6A7262)),
          ),
        ],
      );
    });
  }
}
