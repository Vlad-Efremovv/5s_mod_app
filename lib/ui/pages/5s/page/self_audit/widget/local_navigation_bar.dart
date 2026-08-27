import 'package:flutter/material.dart';
import 'package:lean_production/ui/common/values/colors.dart';
import 'package:lean_production/ui/common/widgets/navigation_button.dart';

Widget buildLocalNavigationBar(
    int type, String title1, String title2, Function(int) onTap) {
  return Row(
    children: [
      Expanded(
        child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              buttonForward(
                title1,
                color: type == 0 ? AppColors.mainKsc : AppColors.white,
                colorTxt: type == 0 ? AppColors.white : Colors.black,
                elevation: type == 0 ? 0 : 1,
                radius: 15,
                () => onTap(0),
              ),
              buttonForward(
                title2,
                color: type == 1 ? AppColors.mainKsc : AppColors.white,
                colorTxt: type == 1 ? AppColors.white : Colors.black,
                elevation: type == 1 ? 0 : 1,
                radius: 15,
                () => onTap(1),
              ),
            ])),
      ),
    ],
  );
}
