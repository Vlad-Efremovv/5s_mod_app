import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lean_production/main.dart';
import 'package:lean_production/ui/common/values/colors.dart';

import 'regular_text.dart';

AppBar buildAppBar(String title, {VoidCallback? onPressed}) {
  return AppBar(
    backgroundColor: Colors.white,
    leading: IconButton(
      icon: const Icon(Icons.arrow_back_ios, color: AppColors.blueOK),
      onPressed: onPressed ??
          () {
            navigatorKey.currentState?.pop();
          },
    ),
    title: RegularText(text: title, bold: true),
    centerTitle: true,
    actions: const [
      Icon(Icons.arrow_back_ios, color: Colors.transparent),
      Icon(Icons.arrow_back_ios, color: Colors.transparent)
    ],
  );
}

class AppBarKscLogo extends StatelessWidget {
  final Color color;

  const AppBarKscLogo({
    super.key,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SvgPicture.asset(
        "assets/icons/ksc_log.svg",
        width: 30,
        height: 30,
        color: color, // Используем переданный цвет
      ),
    );
  }
}
