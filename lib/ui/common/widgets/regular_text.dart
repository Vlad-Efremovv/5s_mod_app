import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegularText extends StatelessWidget {
  final Color? color;
  final String text;
  final double? size;
  final bool? bold;
  final bool wrap;
  final TextAlign? alignment;

  const RegularText(
      {super.key,
      this.color = Colors.black,
      required this.text,
      this.size = 0,
      this.bold = false,
      this.wrap = false,
      this.alignment = TextAlign.start});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      softWrap: wrap,
      maxLines: wrap ? null : 1,
      textAlign: alignment,
      style: TextStyle(
          color: color,
          fontWeight: bold == true ? FontWeight.bold : FontWeight.w300,
          fontSize: size == 0 ? 18.sp : size),
    );
  }
}
