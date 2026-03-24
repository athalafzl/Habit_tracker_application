import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';

class Calender extends StatelessWidget {
  const Calender({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.fromLTRB(12, 8, 12, 16),
      child: Column(
        children: [
          TableCalendar(
            focusedDay: DateTime.now(),
            firstDay: DateTime.utc(2020),
            lastDay: DateTime.utc(2050),
            calendarFormat: CalendarFormat.month,
            startingDayOfWeek: StartingDayOfWeek.sunday,
            rowHeight: 52,
            daysOfWeekHeight: 40,
            headerStyle: HeaderStyle(
              titleTextStyle: GoogleFonts.poppins(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              titleCentered: true,
              formatButtonVisible: false,
              leftChevronIcon: Icon(
                Icons.chevron_left,
                color: Color(0xFF6A7282),
                size: 24.sp,
              ),
              rightChevronIcon: Icon(
                Icons.chevron_right,
                color: Color(0xFF6A7282),
                size: 24.sp,
              ),
              headerPadding: EdgeInsets.symmetric(vertical: 8.h),
            ),
            daysOfWeekStyle: DaysOfWeekStyle(
              weekdayStyle: GoogleFonts.inter(
                color: Color(0xFF6A7282),
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
              weekendStyle: GoogleFonts.inter(
                color: Color(0xFF6A7282),
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            calendarStyle: CalendarStyle(
              cellMargin: EdgeInsets.all(4.w),
              todayDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                color: Colors.transparent,
                border: Border.all(
                  color: Color(0xFF4F7CFF),
                  width: 1.8.w,
                ),
                shape: BoxShape.rectangle,
              ),
              selectedDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                color: Color(0xFF4F7CFF),
                shape: BoxShape.rectangle,
              ),
              defaultTextStyle: GoogleFonts.inter(
                color: Color(0xFF99A1AF),
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
              todayTextStyle: GoogleFonts.inter(
                color: Theme.of(context).colorScheme.onSurface,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
              selectedTextStyle: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
              weekendTextStyle: GoogleFonts.inter(
                color: Color(0xFF99A1AF),
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
              outsideTextStyle: GoogleFonts.inter(
                color: Color(0xFFD1D5DB),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(15.w),
            child: Divider(
              height: 1.h,
              color: Colors.grey.shade200,
            ),
          ),
          // Legend row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 20.w,
                height: 20.h,
                decoration: BoxDecoration(
                  color: Color(0xFF4F7CFF),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 6),
              Text(
                "Completed",
                style: GoogleFonts.inter(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF4A5565),
                ),
              ),
              SizedBox(width: 20),
              Container(
                width: 20.w,
                height: 20.h,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Color(0xFF4F7CFF),
                    width: 1.5.w,
                  ),
                ),
              ),
              SizedBox(width: 6),
              Text(
                "Today",
                style: GoogleFonts.inter(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF6A7282),
                ),
              ),
            ],
          ),
          SizedBox(height: 5),
        ],
      ),
    );
  }
}
