import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:habit_tracker_app/presentation/widgets/history/calender.dart';
import 'package:habit_tracker_app/presentation/widgets/history/history_streak.dart';
import 'package:habit_tracker_app/presentation/widgets/history/tracker.dart';
import '../widgets/history/title.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 40,
              children: [
                HistoryTitle(),
                Column(
                  spacing: 20,
                  children: [HistoryStreak(), Tracker(), Calender()],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
