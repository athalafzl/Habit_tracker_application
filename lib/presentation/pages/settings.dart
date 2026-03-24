import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:habit_tracker_app/presentation/controllers/settings_controller.dart';
import 'package:habit_tracker_app/presentation/widgets/settings/data_manage.dart';
import 'package:habit_tracker_app/presentation/widgets/settings/settings_title.dart';
import 'package:habit_tracker_app/presentation/widgets/settings/theme_switch.dart';

class SettingsPage extends StatelessWidget {
  SettingsPage({super.key});
  final SettingsController controller = Get.put(SettingsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Padding(
            padding: EdgeInsetsGeometry.all(20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 40,
              children: [
                SettingsTitle(),
                Column(
                  spacing: 40,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ThemeSwitch(controller: controller),
                    DataManage(controller: controller),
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
