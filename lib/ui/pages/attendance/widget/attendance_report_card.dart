import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:lean_production/ui/common/style/bug_text.dart';
import 'package:lean_production/ui/common/style/standard_text.dart';
import 'package:lean_production/ui/common/widgets/navigation_button.dart';
import 'package:lean_production/ui/common/widgets/custom_drop_field.dart';

import '../../../../network/model/attendance_get_all_entity.dart';
import '../../../common/style/title_text.dart';
import '../../../common/widgets/card.dart';
import '../../../common/widgets/custom_text_field.dart';
import '../bloc/attendance_cubit.dart';
import '../constant/constant.dart';

class AttendanceReportCard extends StatefulWidget {
  final List<AttendanceGetAllAllAttendanceMembersEntity> member;
  final List<AttendanceGetAllAllAttendanceAttendanceEntity> sortList;
  final bool edit;
  final int division;
  final BuildContext context;
  final Function() closeEdit;

  /// табель для заполнения отработаных часов сотрудника
  AttendanceReportCard({
    required this.member,
    required this.sortList,
    required this.edit,
    required this.division,
    required this.context,
    required this.closeEdit,
  });

  @override
  _AttendanceReportCardState createState() => _AttendanceReportCardState();
}

class _AttendanceReportCardState extends State<AttendanceReportCard> {
  late List<TextEditingController> _controllers;

  @override
  void dispose() {
    // Очистка контроллеров при уничтожении виджета
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _controllers = List.generate(
        widget.member.length, (index) => TextEditingController(text: "8"));

    return Column(
      children: [
        CustomCard(
            widths: double.infinity,
            child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const BigText(text: 'Табель', textAlign: TextAlign.start),
                      const SizedBox(height: 15),
                      if (!widget.edit)
                        ...List.generate(widget.sortList.length, (index) {
                          MapEntry reason = LIST_REASON.entries.firstWhere(
                            (entry) =>
                                entry.value == widget.sortList[index].time,
                            orElse: () => MapEntry('', 0),
                          );

                          return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(children: [
                                  Expanded(
                                      child: StandardText(
                                          text: widget.sortList[index].fullName,
                                          size: 16)),
                                  SizedBox(width: 5),
                                  TitleText(
                                      text: reason.key != ''
                                          ? reason.key
                                          : "${widget.sortList[index].time} ч"),
                                  const Divider()
                                ])
                              ]);
                        }),
                      if (widget.edit)
                        ...List.generate(
                            widget.member.length,
                            (index) => Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Slidable(
                                          endActionPane: ActionPane(
                                              extentRatio: 0.6,
                                              motion: const ScrollMotion(),
                                              children: [
                                                SizedBox(
                                                    width: MediaQuery
                                                                .of(context)
                                                            .size
                                                            .width /
                                                        2,
                                                    child: Padding(
                                                        padding: const EdgeInsets
                                                            .symmetric(
                                                            horizontal: 10),
                                                        child:
                                                            CustomDropdownButtonFormField(
                                                                dropList:
                                                                    LIST_REASON
                                                                        .keys
                                                                        .toList(),
                                                                onChanged:
                                                                    (value) {
                                                                  _controllers[
                                                                          index]
                                                                      .text = LIST_REASON
                                                                          .keys
                                                                          .toList()[
                                                                      value];
                                                                },
                                                                size: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .width /
                                                                    2))),
                                                //SizedBox(width: 2),
                                                // SlidableAction(
                                                //     flex: 2,
                                                //     onPressed:
                                                //         (customSlidableAction) =>
                                                //             _controllers[index]
                                                //                 .text = "Б",
                                                //     backgroundColor:
                                                //         AppColors.mainKsc,
                                                //     foregroundColor:
                                                //         Colors.white,
                                                //     icon: Icons
                                                //         .medical_services_outlined,
                                                //     label: 'Больничный',
                                                //     borderRadius:
                                                //         BorderRadius.circular(
                                                //             20)),
                                                // SizedBox(width: 2),
                                                // SlidableAction(
                                                //     flex: 2,
                                                //     onPressed:
                                                //         (customSlidableAction) =>
                                                //             _controllers[index]
                                                //                 .text = "Н",
                                                //     backgroundColor:
                                                //         AppColors.mainKsc,
                                                //     foregroundColor:
                                                //         Colors.white,
                                                //     icon: Icons.directions_walk,
                                                //     label: 'Невыход',
                                                //     borderRadius:
                                                //         BorderRadius.circular(
                                                //             20))
                                              ]),
                                          child: Row(children: [
                                            Expanded(
                                                child: StandardText(
                                                    text: widget
                                                        .member[index].fullName,
                                                    size: 16)),
                                            SizedBox(width: 5),
                                            SizedBox(
                                                width: 65,
                                                height: 60,
                                                child: CustomTextFielders(
                                                    controller:
                                                        _controllers[index],
                                                    newValue: (time) {
                                                      if (_controllers[index]
                                                              .text
                                                              .length >
                                                          2) {
                                                        _controllers[index]
                                                                .text =
                                                            _controllers[index]
                                                                .text
                                                                .substring(
                                                                    0, 2);
                                                        return;
                                                      }
                                                      widget.sortList[index]
                                                              .time =
                                                          int.parse(time);
                                                    },
                                                    textInputType:
                                                        TextInputType.number,
                                                    textAlign:
                                                        TextAlign.center))
                                          ])),
                                      const Divider()
                                    ]))
                    ]))),
        if (widget.edit)
          SizedBox(
              width: double.infinity,
              child: buttonForward(
                "Сохранить",
                () async {
                  await widget.context
                      .read<AttendanceCubit>()
                      .saveData(_controllers, widget.member, widget.sortList);
                  widget.closeEdit();
                },
                isMargin: false,
              ))
      ],
    );
  }
}
