import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:habit_tracker_app/presentation/controllers/add_controller.dart';

class HabitName extends StatelessWidget {
  final AddController controller;
  const HabitName({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Text(
          "Habit Name",
          style: GoogleFonts.inter(fontSize: 16.sp, fontWeight: FontWeight.w600),
        ),
        TextFormField(
          initialValue: controller.habitName.value,
          maxLengthEnforcement: MaxLengthEnforcement.enforced,
          maxLength: 30,
          onChanged: (value) {
            controller.habitName.value = value;
          },
          decoration: InputDecoration(
            counterText: "",
            hintText: "e.g., Drink 8 glasses of water",
            hintStyle: GoogleFonts.inter(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
            filled: true,
            fillColor: Theme.of(context).cardColor,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFF3F4F6), width: 2),
              borderRadius: BorderRadius.circular(12.r),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Color(0xFF4F7CFF), width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
