import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SmallText extends StatelessWidget {
  final Color color;
  final bool overflow;
  final String text;
  final double size;
  final bool bold;
  final TextAlign alignment;
  final bool wrap;

  const SmallText(
      {super.key,
      this.overflow = false,
      this.color = Colors.black,
      required this.text,
      this.size = 0,
      this.bold = false,
      this.alignment = TextAlign.start,
      this.wrap = false});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      overflow: overflow ? TextOverflow.ellipsis : TextOverflow.visible,
      softWrap: wrap,
      maxLines: wrap ? null : 1,
      textAlign: alignment,
      style: TextStyle(
          color: color,
          fontWeight: bold == true ? FontWeight.bold : FontWeight.w300,
          fontSize: size == 0 ? 14.sp : size),
    );
  }
}
