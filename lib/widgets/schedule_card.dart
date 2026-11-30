import 'package:flutter/material.dart';

import 'package:calendar_scheduler/consts/colors.dart';

// 시간을 표현하는 위젯
class _Time extends StatelessWidget {
  final int startTime;   // 시작 시간
  final int endTime;   // 종료 시간

  const _Time({
    Key? key,

    required this.startTime,
    required this.endTime,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      color: PRIMARY_COLOR,
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
    );

    // 시간을 위에서 아래로 배치
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${startTime.toString().padLeft(2, '0')}:00',   // 숫자가 두 자릿수가 안 되면 0을 삽입
          style: textStyle,
        ),
        Text(
          '${endTime.toString().padLeft(2, '0')}:00',   // 숫자가 두 자릿수가 안 되면 0을 삽입
          style: textStyle.copyWith(
            fontSize: 10.0,
          ),
        ),
      ],
    );
  }
}

// 렌더링하는 위젯
class _Content extends StatelessWidget {
  final String content;

  const _Content({
    Key? key,

    required this.content,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Text(
        content,
      ),
    );
  }
}