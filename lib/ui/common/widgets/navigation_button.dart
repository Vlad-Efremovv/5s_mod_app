import 'dart:ui';

import '../../../main.dart';
import '../style/standard_text.dart';
import '../values/colors.dart';
import 'card.dart';

ButtonCard buttonCancel({Color? color, Color? colorTxt}) {
  return ButtonCard(
    elevation: 0,
    radius: 10,
    color: color ?? AppColors.buttonDisabled,
    onPressed: () => navigatorKey.currentState?.pop(),
    child: StandardText(text: "Отмена", color: colorTxt ?? AppColors.fieldText),
  );

  // return TextButton(
  //   onPressed: () {
  //     navigatorKey.currentState?.pop();
  //   },
  //   style: lockedStyle(),
  //   child: const TitleText(
  //     text: 'Отмена',
  //     textAlign: TextAlign.center,
  //   ),
  // );
}

///  действие / надпись/
ButtonCard buttonForward(
  String title,
  onPressed, {
  Color? color,
  Color? colorTxt,
  double radius = 10,
  double elevation = 0,
  bool? isMargin,
}) {
  return ButtonCard(
    elevation: elevation,
    radius: radius,
    color: color ?? AppColors.buttonDefault,
    isMargin: isMargin ?? true,
    onPressed: onPressed,
    child: StandardText(
      text: title,
      color: colorTxt ?? AppColors.white,
      size: 16,
      textAlign: TextAlign.center,
    ),
  );

  // return TextButton(
  //     onPressed: onPressed,
  //     style: color ? activeStyle() : lockedStyle(),
  //     child: TitleText(
  //       text: title,
  //       color: color ? Colors.white : Colors.black87,
  //     ));
}
