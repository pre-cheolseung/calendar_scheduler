import 'package:flutter/material.dart';

import 'package:calendar_scheduler/widgets/main_calendar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key}); // const 생성자 : 최초 선언 후 변경 불가능한 빌드 타임 함수

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 시스템 UI 피해서 UI 구현
      body: SafeArea(
        // 달력과 리스트를 세로로 배치
        child: Column(
          children: [
            MainCalendar(), // 달력 위젯
          ],
        ),
      ),
    );
  }
}