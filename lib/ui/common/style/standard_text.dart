import 'package:flutter/material.dart';
import 'package:lean_production/ui/common/style/size_text.dart';

class StandardText extends StatelessWidget {
  final String text;
  final double? size;
  final TextAlign? textAlign;
  final Color? color;

  const StandardText({
    super.key,
    required this.text,
    this.size,
    this.textAlign,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign ?? TextAlign.start,
      style: TextStyle(
        color: color ?? Colors.black,
        fontSize: getTextSize(size ?? 14),
        fontWeight: FontWeight.w400,
        letterSpacing: .2,
      ),
    );
  }
}
