import 'package:flutter/material.dart';

import 'package:calendar_scheduler/consts/colors.dart';

import 'package:table_calendar/table_calendar.dart';

class MainCalendar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return TableCalendar(
      focusedDay: DateTime.now(), // 화면에 보여지는 날
      firstDay: DateTime(1800, 1, 1), // 첫째 날
      lastDay: DateTime(3000, 1 ,1), // 마지막 날
      // 달력 최상단 스타일
      headerStyle: HeaderStyle(
        formatButtonVisible: false, // 달력 크기 선택 옵션 삭제
        titleCentered: true, // 제목 중앙에 위치
        // 제목 글꼴
        titleTextStyle: TextStyle(
          fontSize: 16.0,
          fontWeight: FontWeight.w700,
        )
      ),
      calendarStyle: CalendarStyle(
        isTodayHighlighted: false,
        // 기본 날짜
        defaultDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6.0),
          color: LIGHT_GREY_COLOR,
        ),
        // 주말 날짜
        weekendDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6.0),
          color: LIGHT_GREY_COLOR,
        ),
        // 선택된 날짜
        selectedDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6.0),
          border: Border.all(
            color: PRIMARY_COLOR,
            width: 1.0,
          ),
        ),
        // 기본 글꼴
        defaultTextStyle: TextStyle(
          color: DART_GREY_COLOR,
          fontWeight: FontWeight.w600,
        ),
        // 주말 글꼴
        weekendTextStyle: TextStyle(
          color: DART_GREY_COLOR,
          fontWeight: FontWeight.w600,
        ),
        // 선택된 날짜
        selectedTextStyle: TextStyle(
          color: DART_GREY_COLOR,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}