import 'package:flutter/material.dart';

import 'package:calendar_scheduler/consts/colors.dart';
import 'package:calendar_scheduler/widgets/custom_text_field.dart';

// 일정 BottomSheet
class ScheduleBottomSheet extends StatefulWidget {
  const ScheduleBottomSheet({super.key});

  @override
  State<ScheduleBottomSheet> createState() => _ScheduleBottomSheetState();
}

class _ScheduleBottomSheetState extends State<ScheduleBottomSheet> {
  final GlobalKey<FormState> formKey = GlobalKey();   // 폼 상태를 관리할 키

  int? startTime;   // 시작 시간 저장 변수
  int? endTime;   // 종료 시간 저장 변수
  String? content;   // 내용 저장 변수

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;   // 키보드 높이

    return Form(
      key: formKey,
      child: SafeArea(
        bottom: false,   // Bottom overflowed 경고 방지
        child: Container(
          // color 대신 decoration으로 배경색과 상단 둥근 모서리 지정
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(20.0),
            ),
          ),
          height: MediaQuery.of(context).size.height / 2 + bottomInset,   //  화면 반 높이에 키보드 높이 추가
          child: Padding(
            padding: EdgeInsets.only(
              left: 16.0,
              right: 16.0,
              top: 12.0,
              bottom: bottomInset + 8.0,   // 패딩에 키보드 높이 추가해서 위젯이 전반적으로 상승
            ),
            child: Column(
              children: [
                // 드래그 핸들 바(손잡이)
                Container(
                  width: 40.0,
                  height: 4.0,
                  margin: const EdgeInsets.only(bottom: 16.0),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2.0),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        label: 'Start time',
                        isTime: true,
                        onSaved: (String? val) {
                          startTime = int.parse(val!);
                        },
                        validator: timeValidator,   // 검증 함수
                      ),
                    ),
                    const SizedBox(width: 16.0),
                    Expanded(
                      child: CustomTextField(
                        label: 'End time',
                        isTime: true,
                        onSaved: (String? val) {
                          endTime = int.parse(val!);
                        },
                        validator: timeValidator,   // 검증 함수
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8.0),
                Expanded(
                  child: CustomTextField(
                    label: 'Content',
                    isTime: false,
                    onSaved: (String? val) {
                      content = val;
                    },
                    validator: contentValidator,   // 검증 함수
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: onSavePressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: PRIMARY_COLOR,   // 버튼 배경색
                      foregroundColor: Colors.white,   // 버튼 글자색
                      elevation: 0,   // 그림자를 빼서 플랫하고 모던한 느낌
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),   // 입력창과 동일한 12.0 둥근 모서리
                      ),
                    ),
                    child: Text(
                      'Save',
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void onSavePressed() {
    if (formKey.currentState != null && formKey.currentState!.validate()) {
      formKey.currentState!.save();

      // TODO: DB 저장 로직

      Navigator.of(context).pop();
    }
  }

  String? timeValidator(String? val) {
    if (val == null || val.isEmpty) {
      return 'Please enter the value!';
    }

    final number = int.tryParse(val);

    if (number == null || number < 0 || number > 24) {
      return 'Please enter 0 ~ 24!';
    }

    return null;
  }

  String? contentValidator(String? val) {
    if (val == null || val.isEmpty) {
      return 'Please enter the content!';
    }

    return null;
  }
}