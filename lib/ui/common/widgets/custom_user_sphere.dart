import 'package:flutter/material.dart';

import '../style/size_text.dart';
import '../values/colors.dart';

class CustomUserSphere extends StatelessWidget {
  const CustomUserSphere({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            gradient: LinearGradient(
              colors: [
                AppColors.mainKscDark,
                AppColors.mainKsc,
                AppColors.mainKsc.withOpacity(.5)
              ],
              begin: Alignment.centerRight,
              end: Alignment.centerLeft,
            )),
        child: SizedBox(
          height: getTextSize(40),
          width: getTextSize(40),
        ));
  }
}
