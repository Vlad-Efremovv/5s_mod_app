import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../main.dart';
import '../values/colors.dart';
import 'card.dart';
import 'regular_text.dart';

/// размер\ количество\ лист путе по порядку\ лист иконок по порядку\ лист названий по порядку\
List<Widget> mainCardList(
  context,
  double size,
  int count,
  List<List<String>> data,
) {
  return List.generate(
    count,
    (index) => _card(
      size,
      context,
      index,
      data[0],
      data[1],
      data[2],
      false,
    ),
  );
}

GridView mainCardMatrix(
  context,
  double size,
  List<List<String>> data,
) {
  return GridView.builder(
    physics: const ScrollPhysics(),
    shrinkWrap: true,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
    ),
    itemBuilder: (context, index) {
      return _card(
        size,
        context,
        index,
        data[0],
        data[1],
        data[2],
        true,
      );
    },
    itemCount: data[0].length,
  );
}

Container _card(
  double size,
  context,
  int index,
  List<String> navigateList,
  List<String> iconList,
  List<String> nameList,
  bool isMargin,
) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 5.w),
    height: size,
    width: size,
    child: ButtonCard(
      isMargin: isMargin,
      onPressed: () {
        navigatorKey.currentState?.pushNamed(navigateList[index]);
        //Navigator.pushNamed(context, navigateList[index]);
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              margin: EdgeInsets.only(top: 10.h),
              child: SvgPicture.asset(
                iconList[index],
                width: 50.w,
                height: 50.h,
                color: AppColors.mainKsc,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: RegularText(
                  size: 10.sp,
                  wrap: true,
                  text: nameList[index],
                  alignment: TextAlign.center),
            ),
          ),
        ],
      ),
    ),
  );
}
