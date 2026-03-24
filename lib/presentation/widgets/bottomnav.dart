import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:habit_tracker_app/presentation/pages/settings.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:habit_tracker_app/presentation/pages/home.dart';
import 'package:habit_tracker_app/presentation/pages/add.dart';
import 'package:habit_tracker_app/presentation/pages/history.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      backgroundColor: Theme.of(context).cardColor,
      tabs: [
        PersistentTabConfig(
          screen: HomePage(),
          item: ItemConfig(
            icon: HugeIcon(
              icon: HugeIcons.strokeRoundedHome09,
              color: Color(0xFF4F7CFF),
              size: 24.sp,
              strokeWidth: 2.0,
            ),
            inactiveIcon: HugeIcon(
              icon: HugeIcons.strokeRoundedHome09,
              color: Color(0xFFB0B7C3),
              size: 24.sp,
              strokeWidth: 1.8,
            ),
            title: "Home",
            textStyle: GoogleFonts.inter(
              fontSize: 10.sp,
              fontWeight: FontWeight.w700,
              height: 1.8.h,
            ),
            activeForegroundColor: Color(0xFF4F7CFF),
            inactiveForegroundColor: Color(0xFFB0B7C3),
          ),
        ),
        PersistentTabConfig(
          screen: AddPage(),
          item: ItemConfig(
            icon: HugeIcon(
              icon: HugeIcons.strokeRoundedAddCircle,
              color: Color(0xFF4F7CFF),
              size: 24.sp,
              strokeWidth: 2.0,
            ),
            inactiveIcon: HugeIcon(
              icon: HugeIcons.strokeRoundedAddCircle,
              color: Color(0xFFB0B7C3),
              size: 24.sp,
              strokeWidth: 1.8,
            ),
            title: "Add",
            textStyle: GoogleFonts.inter(
              fontSize: 10.sp,
              fontWeight: FontWeight.w700,
              height: 1.8.h,
            ),
            activeForegroundColor: Color(0xFF4F7CFF),
            inactiveForegroundColor: Color(0xFFB0B7C3),
          ),
        ),
        PersistentTabConfig(
          screen: HistoryPage(),
          item: ItemConfig(
            icon: HugeIcon(
              icon: HugeIcons.strokeRoundedCalendar04,
              color: Color(0xFF4F7CFF),
              size: 24.sp,
              strokeWidth: 2.0,
            ),
            inactiveIcon: HugeIcon(
              icon: HugeIcons.strokeRoundedCalendar04,
              color: Color(0xFFB0B7C3),
              size: 24.sp,
              strokeWidth: 1.8,
            ),
            title: "History",
            textStyle: GoogleFonts.inter(
              fontSize: 10.sp,
              fontWeight: FontWeight.w700,
              height: 1.8.h,
            ),
            activeForegroundColor: Color(0xFF4F7CFF),
            inactiveForegroundColor: Color(0xFFB0B7C3),
          ),
        ),
        PersistentTabConfig(
          screen: SettingsPage(),
          item: ItemConfig(
            icon: HugeIcon(
              icon: HugeIcons.strokeRoundedSettings01,
              color: Color(0xFF4F7CFF),
              size: 24.sp,
              strokeWidth: 2.0,
            ),
            inactiveIcon: HugeIcon(
              icon: HugeIcons.strokeRoundedSettings01,
              color: Color(0xFFB0B7C3),
              size: 24.sp,
              strokeWidth: 1.8,
            ),
            title: "Settings",
            textStyle: GoogleFonts.inter(
              fontSize: 10.sp,
              fontWeight: FontWeight.w700,
              height: 1.8.h,
            ),
            activeForegroundColor: Color(0xFF4F7CFF),
            inactiveForegroundColor: Color(0xFFB0B7C3),
          ),
        ),
      ],
      navBarBuilder: (navBarConfig) => Style7BottomNavBar(
        height: 65.h,
        navBarConfig: navBarConfig,
        navBarDecoration: NavBarDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? Color(0xFF1E1E1E)
              : Colors.white,
        ),
        itemAnimationProperties: ItemAnimation(
          duration: Duration(milliseconds: 50),
          curve: Curves.easeInOut,
        ),
      ),
    );
  }
}
