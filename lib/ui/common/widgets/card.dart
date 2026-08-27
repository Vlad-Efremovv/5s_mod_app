import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lean_production/ui/common/style/data_style.dart';
import 'package:lean_production/ui/common/style/size_text.dart';
import 'package:lean_production/ui/common/style/title_text.dart';

import '../../common/values/colors.dart';
import '../style/standard_text.dart';
import 'alert_dialog.dart';
import 'navigation_button.dart';
import 'custom_user_sphere.dart';

class ButtonCard extends StatelessWidget {
  final Widget child;
  final VoidCallback onPressed;
  final bool isMargin;
  final double elevation;
  final double radius;
  final Color color;

  const ButtonCard({
    super.key,
    required this.child,
    required this.onPressed,
    this.isMargin = true,
    this.elevation = 8.0,
    this.radius = 20.0,
    this.color = AppColors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: isMargin
            ? EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w)
            : const EdgeInsets.all(0),
        child: ElevatedButton(
          style: ButtonStyle(
            surfaceTintColor:
                const MaterialStatePropertyAll<Color>(AppColors.white),
            backgroundColor: MaterialStatePropertyAll<Color>(color),
            elevation: MaterialStatePropertyAll<double>(elevation),
            shape: MaterialStatePropertyAll<OutlinedBorder>(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radius),
              ),
            ),
          ),
          onPressed: onPressed,
          child: child,
        ));
  }
}

class CustomCard extends StatelessWidget {
  final Widget child;
  final double widths;
  final Color? color;
  final Color? borderColor;
  final double? borderWidths;

  const CustomCard({
    super.key,
    required this.child,
    required this.widths,
    this.color,
    this.borderColor,
    this.borderWidths,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widths,
      child: Card(
        elevation: 2,
        shadowColor: Colors.grey,
        color: color ?? Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
          side: BorderSide(
            color: borderColor ?? Colors.transparent,
            width: borderWidths ?? 1.0,
          ),
        ),
        child: child,
      ),
    );
  }
}

///карточка аудита
///принимает название\ уровень\ время прохождения\ результат\ лист ответов на вопросы
///при нажатии открывает лит ответов на вопросы
class PassedCard extends StatefulWidget {
  PassedCard({
    super.key,
    required this.name,
    required this.level,
    required this.createdAt,
    this.openAt,
    required this.resultValue,
    required this.resultDetails,
    required this.userName,
    this.detailInfo = false,
  });

  final String name;
  final int level;
  final String createdAt;
  final String? openAt;
  final int resultValue;
  final List resultDetails;
  final String userName;
  bool detailInfo;

  @override
  State<PassedCard> createState() => _PassedCardState();
}

class _PassedCardState extends State<PassedCard> {
  @override
  Widget build(BuildContext context) {
    List sort = widget.resultDetails
      ..sort((a, b) => a.question.level.compareTo(b.question.level));
    var uniqueLevels = sort.map((el) => el.question.level).toSet().toList();

    return CustomCard(
        widths: double.infinity,
        child: InkWell(
          onTap: () => setState(() => widget.detailInfo = !widget.detailInfo),
          child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(children: [
                Row(children: [
                  SizedBox(
                      height: 100 + (uniqueLevels.length * 15),
                      child: VerticalDivider(
                        thickness: 5,
                        color: AppColors.mainKsc,
                      )),
                  Expanded(
                      child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TitleText(text: widget.name),
                                StandardText(text: "Уровень: ${widget.level}C"),
                                StandardText(
                                    text:
                                        "Общая оценка: ${widget.resultValue}"),
                                // Здесь добавляем уровень и баллы для каждого уникального уровня
                                ...List.generate(uniqueLevels.length,
                                    (levelIndex) {
                                  var currentLevel = uniqueLevels[levelIndex];

                                  var questionsForCurrentLevel = sort
                                      .where((el) =>
                                          el.question.level == currentLevel)
                                      .toList();

                                  var totalPoints = questionsForCurrentLevel
                                      .map((el) => el.value)
                                      .reduce((sum, points) => sum + points);

                                  return StandardText(
                                      text:
                                          "Уровень: ${currentLevel.toString()} - ${totalPoints.toString()} баллов");
                                }),
                                StandardText(text: widget.userName)
                              ]))),
                  Icon(widget.detailInfo
                      ? Icons.keyboard_capslock
                      : Icons.keyboard_arrow_down)
                ]),
                Row(children: [
                  Icon(Icons.access_time,
                      color: AppColors.mainKsc, size: getTextSize(20)),
                  Expanded(
                      child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: StandardText(
                              text:
                                  "Cоздан: ${getDateFormat(widget.createdAt)}")))
                ]),
                SizedBox(height: 5),
                if (widget.openAt != null)
                  Row(children: [
                    Icon(Icons.access_time,
                        color: AppColors.statesTxtError, size: getTextSize(20)),
                    Expanded(
                        child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: StandardText(
                                text:
                                    "Выполнить в срок: ${getDateFormat(widget.openAt ?? "")}")))
                  ]),
                if (widget.detailInfo) ...{
                  SizedBox(height: 5),
                  ...List.generate(uniqueLevels.length, (levelIndex) {
                    var currentLevel = uniqueLevels[levelIndex];

                    var questionsForCurrentLevel = sort
                        .where((el) => el.question.level == currentLevel)
                        .toList();

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ...List.generate(
                            questionsForCurrentLevel.length,
                            (index) => Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 5,
                                ),
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      TitleText(
                                          text:
                                              "${currentLevel.toString()}.${(index + 1).toString()} ${questionsForCurrentLevel[index].question.value}"),
                                      Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5),
                                          child: Row(children: [
                                            TitleText(text: "Оценка:\t"),
                                            StandardText(
                                                text: questionsForCurrentLevel[
                                                        index]
                                                    .value
                                                    .toString())
                                          ])),
                                      if (questionsForCurrentLevel[index]
                                              .comment !=
                                          '')
                                        Row(children: [
                                          TitleText(text: "Комментарии:\t"),
                                          Expanded(
                                            child: StandardText(
                                              text: questionsForCurrentLevel[
                                                      index]
                                                  .comment,
                                            ),
                                          ),
                                        ]),
                                      Divider(
                                        color: AppColors.txtSecond
                                            .withOpacity(0.5),
                                      ),
                                    ]))),
                      ],
                    );
                  }),
                }
              ])),
        ));
  }
}

///карточка аудита
///принимает название\ уровень\ время если тест откроется с сколькито
///отдает нажитае кнопки !проверку сами на время!
class AuditCard extends StatelessWidget {
  final String name;
  final String? userName;
  final int level;
  final String? time;
  final String? openTime;

  final Function() onPressed;

  const AuditCard({
    super.key,
    required this.name,
    this.userName,
    required this.level,
    this.time,
    required this.onPressed,
    this.openTime,
  });

  @override
  Widget build(BuildContext context) {
    DateTime? openDateTime;
    if (openTime != null) {
      openDateTime = DateTime.tryParse(openTime!);
    }

    final currentTime = DateTime.now();

    Color iconColor =
        (openDateTime != null && openDateTime.isBefore(currentTime))
            ? AppColors.statesTxtError
            : AppColors.mainKsc;

    return CustomCard(
        widths: double.infinity,
        child: InkWell(
          onTap: onPressed,
          child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(children: [
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                          height: 65,
                          child: VerticalDivider(
                            thickness: 5,
                            color: iconColor,
                          )),
                      Expanded(
                          child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TitleText(text: name),
                                    StandardText(text: "Уровень: $level C"),
                                    if (userName != null)
                                      StandardText(text: "Назначил: $userName"),
                                  ])))
                    ]),
                const SizedBox(height: 5),
                if (time != null)
                  Row(children: [
                    Icon(Icons.access_time,
                        color: AppColors.mainKsc, size: getTextSize(20)),
                    Expanded(
                        child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: StandardText(
                                text: "Cоздан: ${getDateFormat(time ?? '')}")))
                  ]),
                const SizedBox(height: 5),
                if (openTime != null)
                  Row(children: [
                    Icon(Icons.access_time,
                        color: AppColors.statesTxtError, size: getTextSize(20)),
                    Expanded(
                        child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: StandardText(
                                text:
                                    "Выполнить в срок: ${getDateFormat(openTime ?? "")}")))
                  ])
              ])),
        ));
  }
}

class EmployeeCard extends StatelessWidget {
  final String employeeName;
  final String employeeGUID;
  final String employeePosition;
  final String employeeRole;
  final List test;
  final Function(String testGUID, String testName) onPressed;

  const EmployeeCard({
    super.key,
    required this.employeeName,
    required this.employeeGUID,
    required this.employeePosition,
    required this.employeeRole,
    required this.test,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return CustomCard(
        widths: double.infinity,
        child: InkWell(
          onTap: () {
            showDialog(
                context: context,
                builder: (context) {
                  return CustomAlertDialog(
                      title: "Выберите\nтестирование",
                      child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ...List.generate(
                                    test.length,
                                    (index) => Row(children: [
                                          Expanded(
                                              child: buttonForward(
                                                  test[index].testName,
                                                  color:
                                                      AppColors.buttonDisabled,
                                                  colorTxt: AppColors.fieldText,
                                                  () => onPressed(
                                                      test[index].testGUID,
                                                      test[index].testName)))
                                        ])),
                                buttonCancel(
                                    color: Colors.transparent,
                                    colorTxt: AppColors.fieldText)
                              ])));
                });
          },
          child: Padding(
              padding: const EdgeInsets.all(5),
              child: Row(children: [
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: CustomUserSphere()),
                Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                      TitleText(text: employeeName),
                      StandardText(text: employeePosition),
                      Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: StandardText(text: employeeRole))
                    ]))
              ])),
        ));
  }
}

///картачка снятия само\аудита
///принимамет имя сотрдуника \имя теста\ нажатие\ уровень теста\ дата создания
class AssignedCard extends StatelessWidget {
  final String employeeName;
  final String testName;
  final Function() onPressed;
  final int testLevel;
  final String time;
  final String? openTime;

  const AssignedCard({
    super.key,
    required this.employeeName,
    required this.testName,
    required this.onPressed,
    required this.testLevel,
    required this.time,
    this.openTime,
  });

  @override
  Widget build(BuildContext context) {
    DateTime? openDateTime;
    if (openTime != null) {
      openDateTime = DateTime.tryParse(openTime!);
    }

    final currentTime = DateTime.now();

    Color iconColor =
        (openDateTime != null && openDateTime.isBefore(currentTime))
            ? AppColors.statesTxtError
            : AppColors.mainKsc;

    return CustomCard(
        widths: double.infinity,
        child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(children: [
              Row(children: [
                SizedBox(
                    height: 65,
                    child: VerticalDivider(
                      thickness: 5,
                      color: iconColor,
                    )),
                Expanded(
                    child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TitleText(text: testName),
                              StandardText(text: "Уровень: $testLevel C"),
                              StandardText(text: employeeName)
                            ])))
              ]),
              SizedBox(height: 5),
              Row(children: [
                Icon(Icons.access_time,
                    color: AppColors.mainKsc, size: getTextSize(20)),
                Expanded(
                    child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: StandardText(
                            text: "Cоздан: ${getDateFormat(time)}")))
              ]),
              SizedBox(height: 5),
              if (openTime != null)
                Row(children: [
                  Icon(Icons.access_time,
                      color: AppColors.statesTxtError, size: getTextSize(20)),
                  Expanded(
                      child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: StandardText(
                              text:
                                  "Выполнить в срок: ${getDateFormat(openTime ?? "")}")))
                ]),
              SizedBox(
                  height: getTextSize(30),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        buttonForward("Снять", onPressed, isMargin: false)
                      ]))
            ])));
  }
}
