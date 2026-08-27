import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lean_production/ui/common/values/colors.dart';

class TooltipIconButton extends StatelessWidget {
  final String text;
  final Duration showDuration;

  const TooltipIconButton(
      {super.key,
      required this.text,
      this.showDuration = const Duration(seconds: 5)});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 5.w),
      child: Tooltip(
        triggerMode: TooltipTriggerMode.tap,
        message: text,
        showDuration: showDuration,
        textStyle: TextStyle(
            color: AppColors.fieldText,
            fontWeight: FontWeight.w300,
            fontSize: 14.sp),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: const Icon(Icons.info, color: AppColors.mainKsc),
      ),
    );
  }
}
