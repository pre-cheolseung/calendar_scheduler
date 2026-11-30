import 'package:flutter/material.dart';

import 'package:calendar_scheduler/widgets/custom_text_field.dart';

// 일정 BottomSheet
class ScheduleBottomSheet extends StatefulWidget {
  const ScheduleBottomSheet({super.key});

  @override
  State<ScheduleBottomSheet> createState() => _ScheduleBottomSheetState();
}

class _ScheduleBottomSheetState extends State<ScheduleBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: Colors.white,
        height: MediaQuery.of(context).size.height / 2,
        child: CustomTextField(
          label: 'Start time',
          isTime: true,
        ),
      ),
    );
  }
}