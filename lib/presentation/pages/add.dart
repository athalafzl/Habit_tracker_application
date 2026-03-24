import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:habit_tracker_app/presentation/controllers/add_controller.dart';
import 'package:habit_tracker_app/presentation/controllers/settings_controller.dart';
import 'package:habit_tracker_app/presentation/widgets/add/button_add.dart';
import 'package:habit_tracker_app/presentation/widgets/add/habit_name.dart';
import 'package:habit_tracker_app/presentation/widgets/add/title.dart';

import '../widgets/add/choose_colors.dart';
import '../widgets/add/choose_icons.dart';
import '../widgets/add/preview.dart';

class AddPage extends StatelessWidget {
  AddPage({super.key});

  final AddController controller = Get.put(AddController());
  final SettingsController settingsController = Get.put(SettingsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 50,
              children: [
                AddTitle(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 20,
                  children: [
                    HabitName(controller: controller),
                    ChooseIcons(
                      controller: controller,
                      settingsController: settingsController,
                    ),
                    ChooseColors(controller: controller),
                    Preview(controller: controller),
                    ButtonAdd(controller: controller),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
