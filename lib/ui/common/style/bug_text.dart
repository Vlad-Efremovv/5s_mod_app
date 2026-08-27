import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../values/colors.dart';
import 'size_text.dart';

class BigText extends StatelessWidget {
  final TextAlign? textAlign;
  final String text;
  final double? size;

  const BigText({
    super.key,
    required this.text,
    this.size,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign ?? TextAlign.start,
      style: TextStyle(
        color: Colors.black87,
        fontSize: getTextSize(size ?? 16),
        fontWeight: FontWeight.w800,
        letterSpacing: .2,
        height: 1.1,
      ),
    );
  }
}
