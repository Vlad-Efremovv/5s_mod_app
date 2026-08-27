import 'package:flutter/material.dart';
import 'package:lean_production/ui/common/values/colors.dart';

BoxDecoration grayBoxDecoration() {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(15),
    border: Border.all(
      color: AppColors.fieldUnactive,
      width: 2.0,
    ),
  );
}
