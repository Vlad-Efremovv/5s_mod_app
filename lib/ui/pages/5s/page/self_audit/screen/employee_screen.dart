import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/main.dart';
import 'package:lean_production/ui/common/style/standard_text.dart';
import 'package:lean_production/ui/common/style/title_text.dart';
import 'package:lean_production/ui/common/values/colors.dart';
import 'package:lean_production/ui/common/widgets/alert_dialog.dart';
import 'package:lean_production/ui/common/widgets/navigation_button.dart';
import 'package:lean_production/ui/common/widgets/card.dart';
import 'package:lean_production/ui/common/widgets/custom_calendar.dart';
import 'package:lean_production/ui/common/widgets/custom_drop_field.dart';
import 'package:lean_production/ui/common/widgets/flutter_toast.dart';
import 'package:lean_production/ui/pages/5s/common/class/assignment_remove.dart';
import 'package:lean_production/ui/pages/5s/page/self_audit/bloc/selfaudit_cubit.dart';
import 'package:lean_production/ui/pages/5s/page/self_audit/bloc/selfaudit_state.dart';
import 'package:lean_production/ui/pages/5s/page/self_audit/widget/local_navigation_bar.dart';
import 'package:table_calendar/table_calendar.dart';

class EmployeeAssignmentScreen extends StatefulWidget {
  final SelfAuditState state;
  final Function(List<AssignmentRemoveClass>) assignRemoveTest;

  ///Сотрудники
  const EmployeeAssignmentScreen({
    super.key,
    required this.state,
    required this.assignRemoveTest,
  });

  @override
  State<EmployeeAssignmentScreen> createState() =>
      _EmployeeAssignmentScreenState();
}

class _EmployeeAssignmentScreenState extends State<EmployeeAssignmentScreen> {
  DateTime selectedDay = DateTime.now();

  int typeEmp = 0;
  int calendarList = 0;
  List<AssignmentRemoveClass> selectedTests = [];

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      _showTestSelectionDialog(context);
    });
  }

  void _showTestSelectionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return CustomAlertDialog(
            title: "Выберите",
            child: Padding(
                padding: const EdgeInsets.all(5),
                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ...List.generate(
                          2,
                          (index) => Row(children: [
                                Expanded(
                                    child: buttonForward(
                                        index == 0
                                            ? 'Мгновенное назначение' // назначаются на сегодня
                                            : 'Календарь назначений', // назначаются через календарь
                                        color: AppColors.buttonDisabled,
                                        colorTxt: AppColors.fieldText, () {
                                  updateTypePool(0, index);
                                  print(index);
                                  navigatorKey.currentState?.pop();
                                }))
                              ])),
                      buttonCancel(
                          color: Colors.transparent,
                          colorTxt: AppColors.fieldText)
                    ])));
      },
    );
  }

  void updateTypePool(int list, int value) {
    setState(() {
      if (list == 0) {
        typeEmp = value;
      } else if (list == 1) {
        calendarList = value;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.state.employee.isNotEmpty) ...{
          if (typeEmp == 0) ...{
            // Лист для назначения на сегодня
            _buildEmployeeList(context),
          } else ...{
            // Назначение через календарь
            _buildCalendar(context),
          },
        } else
          Center(
            child: StandardText(text: "У вас нет подчиненных сотрудников"),
          )
      ],
    );
  }

  Widget _buildEmployeeList(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: List.generate(
          widget.state.employee.length,
          (index) => EmployeeCard(
            employeeName: widget.state.employee[index].fullName,
            employeeRole: widget.state.employee[index].roleName,
            employeePosition: widget.state.employee[index].position,
            employeeGUID: widget.state.employee[index].userGUID,
            test: widget.state.allSelfAudit,
            onPressed: (String testGUID, String testName) {
              print(testGUID);
              navigatorKey.currentState?.pop();
              widget.assignRemoveTest([
                AssignmentRemoveClass(
                    testId: "0",
                    createdAt: selectedDay.toString(),
                    testGUID: testGUID,
                    employeeGUID: widget.state.employee[index].employeeGUID)
              ]);
              selectedTests = [];
              setState(() {});
            },
          ),
        ),
      ),
    );
  }

  Widget _buildCalendar(BuildContext context) {
    List sort = widget.state.employeeAssign
        .where((el) => isSameDay(DateTime.parse(el.createdAt), selectedDay))
        .toList();

    return Column(
      children: [
        CustomCalendar(
          startDay: DateTime.now(),
          lastDay: DateTime(2050, 1, 1),
          onSelectedDay: (_selectedDay) {
            updateTypePool(1, 0);
            setState(() => selectedDay = _selectedDay);
          },
          onPageChanged: (_selectedDay) {
            updateTypePool(1, 0);
            setState(() => selectedDay = _selectedDay);
          },
          markersDays: widget.state.employeeAssign
              .map((el) => DateTime.parse(el.createdAt))
              .toList(),
          weekNumbersVisible: true,
          calendarFormat: CalendarFormat.month,
        ),
        if (sort.isNotEmpty)
          buildLocalNavigationBar(
            calendarList,
            'Назначить',
            'Назначенные',
            (value) => updateTypePool(1, value),
          ),
        if (calendarList == 1)
          Column(
            children: List.generate(
              sort.length,
              (index) => AssignedCard(
                employeeName: sort[index].employeeName,
                testName: sort[index].testName,
                testLevel: sort[index].testLevel,
                time: sort[index].createdAt,
                onPressed: () {
                  // Удаление назначения
                  context.read<SelfAuditCubit>().assignRemoveTest(
                    [AssignmentRemoveClass(testId: sort[index].id.toString())],
                  );
                },
              ),
            ),
          ),
        if (calendarList == 0)
          _buildSelectedEmployeeCards(context, selectedDay),
      ],
    );
  }

  Widget _buildSelectedEmployeeCards(
      BuildContext context, DateTime selectedDay) {
    return Column(children: [
      ...List.generate(widget.state.employee.length, (index) {
        final emp = widget.state.employee[index];

        // В зависимости от выбранной даты формируем dropList
        List<String> dropList = ["не выбрано"] +
            widget.state.allSelfAudit.map((el) => el.testName).toList();

        // Подбор тестов для текущей даты и сотрудника
        List<AssignmentRemoveClass>? currentTest = selectedTests
            .where((el) =>
                isSameDay(DateTime.parse(el.createdAt), selectedDay) &&
                el.employeeGUID == emp.employeeGUID)
            .toList();

        print(currentTest);

        return CustomCard(
          widths: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Row(children: [
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TitleText(text: emp.fullName),
                      const SizedBox(height: 5),
                      StandardText(text: emp.position),
                      const SizedBox(height: 5),
                      StandardText(text: emp.roleName),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: CustomDropdownButtonFormField(
                  dropList: dropList,
                  dropFirstIndex: currentTest.isNotEmpty
                      ? dropList.indexOf(widget.state.allSelfAudit
                          .where(
                              (el) => el.testGUID == currentTest.first.testGUID)
                          .first
                          .testName)
                      : 0,
                  onChanged: (value) {
                    setState(() {
                      selectedTests.removeWhere((el) =>
                          isSameDay(
                              DateTime.parse(el.createdAt), selectedDay) &&
                          el.employeeGUID == emp.employeeGUID);
                      if (value != 0) {
                        selectedTests.add(AssignmentRemoveClass(
                            testId: "0",
                            createdAt: selectedDay.toString(),
                            employeeGUID: emp.employeeGUID,
                            testGUID: widget.state.allSelfAudit
                                .where((el) => el.testName == dropList[value])
                                .first
                                .testGUID));
                      }
                    });
                    print("Selected Tests: $selectedTests");
                  },
                  size: MediaQuery.of(context).size.width / 3,
                ),
              ),
            ]),
          ),
        );
      }),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(children: [
          buttonForward("Cброс",
              color: AppColors.mainKsc,
              colorTxt: AppColors.white,
              elevation: 0,
              radius: 15, () {
            setState(() {
              selectedTests = [];
            });
          }),
          buttonForward("Сохранить",
              color: AppColors.mainKsc,
              colorTxt: AppColors.white,
              elevation: 0,
              radius: 15, () {
            if (selectedTests.isNotEmpty) {
              print(selectedTests.length);
              widget.assignRemoveTest(selectedTests);
              selectedTests = [];
              setState(() {});
            } else {
              toastInfo(msg: "Нет назначенных тестирований");
            }
          }),
        ]),
      ),
    ]);
  }
}
