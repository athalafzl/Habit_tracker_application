import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:habit_tracker_app/presentation/controllers/habit_controller.dart';
import 'package:habit_tracker_app/presentation/widgets/home/habitcard.dart';
import 'package:habit_tracker_app/presentation/widgets/home/progrescard.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final HabitController habitController = Get.put(HabitController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            spacing: 5,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "My Habits",
                style: GoogleFonts.poppins(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Build consistency, one day at a time",
                style: GoogleFonts.poppins(
                  fontSize: 15.sp,
                  color: const Color(0xFF6A7262),
                ),
              ),
              const SizedBox(height: 30),
              Obx(() => habitController.habits.isEmpty
                  ? const SizedBox.shrink()
                  : Column(
                      children: [
                        ProgresCard(controller: habitController),
                        const SizedBox(height: 20),
                      ],
                    )),
              HabitCard(controller: habitController),
            ],
          ),
        ),
      ),
    );
  }
}
