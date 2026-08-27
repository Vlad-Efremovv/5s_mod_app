import 'package:flutter/material.dart';
import 'package:lean_production/ui/common/style/size_text.dart';
import 'package:lean_production/ui/common/values/colors.dart';

AppText({required String text, double size = 20}) {
  return Center(
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: AppColors.txtMain,
        fontSize: getTextSize(size),
        fontWeight: FontWeight.w500,
        letterSpacing: 1,
      ),
    ),
  );
}
