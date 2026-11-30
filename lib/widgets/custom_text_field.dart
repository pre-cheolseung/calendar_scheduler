import 'package:flutter/material.dart';

import 'package:calendar_scheduler/consts/colors.dart';

class CustomTextField extends StatelessWidget {
  final String label;

  const CustomTextField({
    Key? key,

    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 세로로 텍스트와 텍스트 필드 배치
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: PRIMARY_COLOR,
            fontWeight: FontWeight.w600,
          ),
        ),
        TextFormField(),   // 폼 안에서 텍스트 필드를 쓸 때 사용
      ],
    );
  }
}