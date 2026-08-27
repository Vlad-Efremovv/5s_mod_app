import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../values/colors.dart';

class CustomTextFielders extends StatefulWidget {
  final TextEditingController controller;
  final String? hintText;
  final String? labelText;
  final TextAlign? textAlign;
  final TextInputType? textInputType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Function(String) newValue;
  final FocusNode? focusNode;
  final int? max;
  final List<MaskTextInputFormatter>? inputFormatters;
  final bool? readOnly;

  const CustomTextFielders({
    super.key,
    required this.controller,
    this.hintText,
    this.labelText,
    this.textInputType,
    this.textAlign,
    required this.newValue,
    this.prefixIcon,
    this.suffixIcon,
    this.focusNode,
    this.max,
    this.readOnly,
    this.inputFormatters,
  });

  @override
  State<CustomTextFielders> createState() => _CustomTextFieldersState();
}

class _CustomTextFieldersState extends State<CustomTextFielders> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      minLines: 1,
      maxLines: widget.max ?? 3,
      focusNode: widget.focusNode,
      textAlign: widget.textAlign ?? TextAlign.start,
      keyboardType: widget.textInputType ?? TextInputType.text,
      controller: widget.controller,
      readOnly: widget.readOnly ?? false,
      inputFormatters: widget.inputFormatters,
      decoration: InputDecoration(
        labelText: widget.labelText ?? null,
        labelStyle: TextStyle(
            color: AppColors.fieldText.withOpacity(.7),
            fontWeight: FontWeight.w500),
        hintText: widget.hintText ?? '',
        hintStyle: TextStyle(
            color: AppColors.fieldText.withOpacity(.7),
            fontWeight: FontWeight.w400),
        filled: true,
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.suffixIcon,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide:
              const BorderSide(color: AppColors.fieldUnactive, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide:
              const BorderSide(color: AppColors.fieldUnactive, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide:
              const BorderSide(color: AppColors.fieldUnactive, width: 1),
        ),
      ),
      onChanged: (text) => widget.newValue(text),
    );
  }
}
