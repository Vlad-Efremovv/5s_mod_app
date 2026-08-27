import 'package:flutter/material.dart';

import '../style/title_text.dart';

class CustomAlertDialog extends StatelessWidget {
  final String? title;
  final Widget child;

  const CustomAlertDialog({
    super.key,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      alignment: Alignment.center,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
      ),
      contentPadding: const EdgeInsets.all(0),
      title: title != null
          ? TitleText(
              text: title ?? "",
              size: 18,
              textAlign: TextAlign.center,
            )
          : null,
      content: child,
    );
  }
}
