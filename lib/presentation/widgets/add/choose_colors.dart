import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../controllers/add_controller.dart';

class ChooseColors extends StatelessWidget {
  const ChooseColors({
    super.key,
    required this.controller,
  });

  final AddController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 15,
      children: [
        Text(
          "Choose Color",
          style: GoogleFonts.inter(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: controller.colors.length,
          gridDelegate:
              SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
          itemBuilder: (context, index) {
            return Obx(() {
              final isSelected =
                  controller.selectColors.value == index;
              return GestureDetector(
                onTap: () => controller.selectColor(index),
                child: Container(
                  decoration: BoxDecoration(
                    color: controller.colors[index],
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: isSelected
                      ? Icon(
                          Icons.check_circle,
                          color: Colors.white,
                          size: 30.sp,
                        )
                      : null,
                ),
              );
            });
          },
        ),
      ],
    );
  }
}
