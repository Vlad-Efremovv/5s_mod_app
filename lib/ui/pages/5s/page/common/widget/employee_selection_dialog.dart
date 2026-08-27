import 'package:flutter/material.dart';
import 'package:lean_production/global.dart';
import 'package:lean_production/ui/common/values/colors.dart';
import 'package:lean_production/ui/common/widgets/custom_text_field.dart';
import 'package:lean_production/ui/common/widgets/flutter_toast.dart';

import '../../../../../../main.dart';
import '../../../../../common/style/standard_text.dart';
import '../../../../../common/style/title_text.dart';
import '../../../../../common/widgets/alert_dialog.dart';
import '../../../../../common/widgets/navigation_button.dart';
import '../../../../../common/widgets/card.dart';
import '../../../../../common/widgets/custom_calendar.dart';
import '../../../../../common/widgets/custom_check_box.dart';


class EmployeeSelectionDialog extends StatefulWidget {
  final List<String> employeesName;
  final List<String> employeesGUID;
  final int testId;
  final bool selfPurpose;
  final Function(Map<String, Object> data) onChanged;

  /// Окно для формарования плана мп (основан на коментах пройденного тестирования)
  /// назначается на сотрудников
  const EmployeeSelectionDialog({
    super.key,
    required this.employeesName,
    required this.employeesGUID,
    required this.testId,
    required this.selfPurpose,
    required this.onChanged,
  });

  @override
  EmployeeSelectionDialogState createState() => EmployeeSelectionDialogState();
}

class EmployeeSelectionDialogState extends State<EmployeeSelectionDialog> {
  List<int> checkIndex = [];
  DateTime selectedDay = DateTime.now();


  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomAlertDialog(
        title: 'Выберите сотрудника',
        child: Padding(
            padding: const EdgeInsets.all(5),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              SingleChildScrollView(
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                ...List.generate(
                    widget.employeesGUID.length,
                    (index) => Row(children: [
                          CustomCheckBox(
                              value: checkIndex.contains(index),
                              onChanged: (bool check) {
                                print(check);
                                setState(() {
                                  check
                                      ? checkIndex.add(index)
                                      : checkIndex.remove(index);
                                });
                              }),
                          Expanded(
                              child: Padding(
                                  padding: const EdgeInsets.all(5),
                                  child: TitleText(
                                      text: widget.employeesName[index])))
                        ])),
                if (widget.selfPurpose)
                  buttonForward(
                    "Назначить себя",
                    () async {
                      String fullNameUser = (await Global.secureStorageService
                              .readSecureData("fullName"))
                          .toString();
                      String guidUser = (await Global.secureStorageService
                              .readSecureData("GUID"))
                          .toString();

                      navigatorKey.currentState?.pop();
                      showDialogCalendar(
                        context,
                        [fullNameUser],
                        [guidUser],
                        widget.testId,
                      );
                    },
                    color: AppColors.buttonDisabled,
                    colorTxt: AppColors.txtMain,
                  )
              ])),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                buttonCancel(),
                Expanded(
                  child: buttonForward("Выбрать", () {
                    if (checkIndex.isEmpty) {
                      toastInfo(msg: "Выберите сотрудника");
                    } else {
                      navigatorKey.currentState?.pop();
                      showDialogCalendar(
                          context,
                          checkIndex
                              .map((index) => widget.employeesName[index])
                              .toList(),
                          checkIndex
                              .map((index) => widget.employeesGUID[index])
                              .toList(),
                          widget.testId);
                    }
                  }),
                )
              ])
            ])));
  }

  Future<dynamic> showDialogCalendar(
    BuildContext context,
    List<String> employeeFullName,
    List<String> employeeGUID,
    int testId,
  ) {
    String comment = '';
    return showDialog(
        context: context,
        builder: (BuildContext dialogContext) {
          return CustomAlertDialog(
              title: 'Выберите дату',
              child: Container(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width,
                    maxHeight: MediaQuery.of(context).size.height * 3 / 4,
                    minWidth: MediaQuery.of(context).size.width,
                    minHeight: MediaQuery.of(context).size.height * 2 / 3,
                  ),
                  child: Padding(
                      padding: const EdgeInsets.all(3),
                      child: SingleChildScrollView(
                          child:
                              Column(mainAxisSize: MainAxisSize.min, children: [
                        CustomCalendar(
                          startDay: DateTime.now(),
                          lastDay: DateTime(2050, 1, 1),
                          onSelectedDay: (_selectedDay) {
                            print(selectedDay);
                            selectedDay = _selectedDay;
                          },
                          onPageChanged: (_selectedDay) {
                            print(selectedDay);
                            selectedDay = _selectedDay;
                          },
                        ),
                        CustomCard(
                            widths: double.infinity,
                            child: Padding(
                                padding: const EdgeInsets.all(5),
                                child: Column(children: [
                                  Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        TitleText(text: 'Сотрудник(и)')
                                      ]),
                                  ...List.generate(
                                      employeeFullName.length,
                                      (index) => StandardText(
                                          text: employeeFullName[index]))
                                ]))),
                        Padding(
                            padding: const EdgeInsets.all(5),
                            child: CustomTextFielders(
                                hintText: "Комментарий",
                                controller:
                                    TextEditingController(text: comment),
                                newValue: (String text) {
                                  comment = text;
                                })),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              buttonCancel(),
                              Expanded(
                                  child: buttonForward("Назначить", () {
                                widget.onChanged({
                                  "testId": testId,
                                  "employeeGUID": employeeGUID,
                                  "openAt": selectedDay.toString(),
                                  "comment": comment
                                });
                              }))
                            ])
                      ])))));
        });
  }
}
