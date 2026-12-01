import 'package:flutter/material.dart';

import 'package:calendar_scheduler/consts/colors.dart';
import 'package:calendar_scheduler/widgets/main_calendar.dart';
import 'package:calendar_scheduler/widgets/schedule_bottom_sheet.dart';
import 'package:calendar_scheduler/widgets/schedule_card.dart';
import 'package:calendar_scheduler/widgets/today_banner.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  // State<HomeScreen> createState() => _HomeScreenState();
  State<HomeScreen> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime selectedDate = DateTime.utc(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 새 일정 버튼
      floatingActionButton: FloatingActionButton(
        backgroundColor: PRIMARY_COLOR,
        onPressed: () {
          // BottomSheet 열기
          showModalBottomSheet(
            context: context,
            isDismissible: true,   // 배경을 탭 했을 때 BottomSheet 닫기
            isScrollControlled: true,   // BottomSheet의 높이를 화면의 최대 높이로 정의하고 스크롤 가능하게 변경
            builder: (_) => ScheduleBottomSheet(
              selectedDate: selectedDate,   // 선택된 날짜를 전달
            ),
          );
        },
        child: Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      // 시스템 UI 피해서 UI 구현
      body: SafeArea(
        // 달력과 리스트를 세로로 배치
        child: Column(
          children: [
            // 달력 위젯
            MainCalendar(
              selectedDate: selectedDate,   // 선택된 날짜를 전달
              onDaySelected: onDaySelected,   // 날짜가 선택될 때마다 실행할 함수
            ),
            const SizedBox(height: 8.0),
            // 선택 날짜와 해당되는 일정을 보여주는 위젯
            TodayBanner(
              selectedDate: selectedDate,
              count: 0,
            ),
            const SizedBox(height: 8.0),
            // 일정 위젯
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),   // 일정 위젯 좌우에 여백 추가
              child: ScheduleCard(
                startTime: 12,
                endTime: 14,
                content: 'Studying programming',
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 날짜가 선택될 때마다 실행할 함수
  void onDaySelected(DateTime selectedDate, DateTime focusedDate) {
    // 상태 변경 시 setState() 함수 실행
    // 값 변경 시 build() 함수 재실행
    // Clean -> setState() -> Dirty -> build() -> Clean
    setState(() {
      this.selectedDate = selectedDate;
    });
  }
}