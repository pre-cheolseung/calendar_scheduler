import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:calendar_scheduler/consts/colors.dart';

class CustomTextField extends StatelessWidget {
  final String label;   // 텍스트 필드 제목
  final bool isTime;   // 시간을 선택하는 텍스트 필드인지 여부
  final FormFieldSetter<String> onSaved;   // 폼 저장 시 실행할 함수
  final FormFieldValidator<String> validator;   // 폼 검증 시 실행할 함수
  final String? initialValue;   // 수정 시 기존 값을 불러오기 위한 초깃값

  const CustomTextField({
    Key? key,

    required this.label,
    required this.isTime,
    required this.onSaved,
    required this.validator,
    this.initialValue,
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
        Expanded(
          flex: isTime ? 0 : 1,
          // 폼 안에서 텍스트 필드를 쓸 때 사용 (여러 개의 텍스트 필드를 제어할 목적)
          child: TextFormField(
            onSaved: onSaved,
            validator: validator,
            initialValue: initialValue,
            cursorColor: Colors.grey,   // 커서 색상 변경
            expands: !isTime,   // 시간 관련 텍스트 필드는 세로 공간 최대로 확장
            // 시간 관련 텍스트 필드일 경우 기본 숫자 키보드
            // 그 외 텍스트 필드일 경우 일반 글자 키보드 
            keyboardType: isTime ? TextInputType.number : TextInputType.multiline,
            maxLines: isTime ? 1 : null,   // 시간 관련 텍스트 필드가 아니면 한 줄 이상 작성 가능
            // 시간 관련 텍스트 필드는 숫자만 입력하도록 제한
            inputFormatters: isTime
              ? [
                  FilteringTextInputFormatter.digitsOnly,
                ]
              : [],
            decoration: InputDecoration(
              border: InputBorder.none,   // 테두리 삭제
              filled: true,   // 배경색을 지정하겠다는 선언
              fillColor: Colors.grey[300],   // 배경색
              suffixText: isTime ? "o'clock" : null,   // 내용 관련 텍스트 필드는 "o'clock" 접미사 추가
            ),
          ),
        ),
      ],
    );
  }
}