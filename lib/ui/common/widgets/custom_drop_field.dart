import 'package:flutter/material.dart';

import '../values/colors.dart';


class CustomDropdownButtonFormField extends StatelessWidget {

  /// принимает мапу из списка значений отдает индекс значения
  const CustomDropdownButtonFormField({
    super.key,
    required this.dropList,
    required this.onChanged,
    required this.size,
    this.dropFirstIndex,
    this.colorError,
    this.labelText,
    this.type = true,
  });

  final Function(int value) onChanged;
  final List<String> dropList;
  final double size;
  final int? dropFirstIndex;
  final int? colorError;
  final String? labelText;
  final bool type;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
        value: dropList[dropFirstIndex ?? 0],
        onChanged: (value) => onChanged(dropList.indexOf(value.toString())),
        items: dropList.map((value) {
          return DropdownMenuItem(
              value: value,
              child: SizedBox(
                width: size,
                child: Text(
                  value,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ));
        }).toList(),
        itemHeight: 50,
        isDense: true,
        isExpanded: true,
        icon: Icon(
          Icons.keyboard_arrow_down_outlined,
          color: AppColors.fieldText.withOpacity(.7),
        ),
        decoration: InputDecoration(
            labelText: labelText ?? '',
            labelStyle: TextStyle(
                color: AppColors.fieldText.withOpacity(.7),
                fontWeight: FontWeight.w500),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 10,
            ),
          border: type
              ? OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: AppColors.statesTxtError,
                    width: 3,
                  ))
              : UnderlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: AppColors.statesTxtError,
                    width: 2,
                  )),
          enabledBorder: type
              ? OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: colorError != null && colorError! == 0
                        ? AppColors.statesTxtError.withOpacity(0.5)
                        : AppColors.fieldUnactive,
                    width: 1,
                  ))
              : UnderlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: colorError != null && colorError! == 0
                        ? AppColors.statesTxtError.withOpacity(1)
                        : AppColors.fieldUnactive,
                    width: 0,
                  )),
          focusedBorder: type
              ? OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: colorError != null && colorError! == 0
                        ? AppColors.statesTxtError.withOpacity(0.5)
                        : AppColors.fieldUnactive,
                    width: 1,
                  ))
              : UnderlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: colorError != null && colorError! == 0
                        ? AppColors.statesTxtError.withOpacity(1)
                        : AppColors.fieldUnactive,
                    width: 0,
                  )),
        ));
  }
}