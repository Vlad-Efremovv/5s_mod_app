import 'package:flutter/material.dart';

import '../values/colors.dart';

class CustomCheckBox extends StatefulWidget {
  CustomCheckBox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  late bool value;
  final Function(bool check) onChanged;

  @override
  State<CustomCheckBox> createState() => _CustomCheckBoxState();
}

class _CustomCheckBoxState extends State<CustomCheckBox> {
  @override
  Widget build(BuildContext context) {
    return Checkbox(
      value: widget.value,
      onChanged: (newValue) {
        widget.onChanged(newValue as bool);
        widget.value = !widget.value;
        setState(() {});
      },
      activeColor: AppColors.mainKsc,
      focusColor: AppColors.mainKscDark,
      checkColor: AppColors.white,
      visualDensity: VisualDensity.compact,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
    );
  }
}
