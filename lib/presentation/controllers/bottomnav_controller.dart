import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:habit_tracker_app/presentation/pages/add.dart';
import 'package:habit_tracker_app/presentation/pages/history.dart';
import 'package:habit_tracker_app/presentation/pages/home.dart';

class BottomNavController extends GetxController {
  RxInt indexNav = 0.obs;

  List<Widget> pages = [HomePage(), AddPage(), HistoryPage()];

  void changeIndex(int index) {
    indexNav.value = index;
  }
}
