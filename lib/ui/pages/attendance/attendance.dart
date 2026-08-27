import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lean_production/ui/common/widgets/loading.dart';

import '../../../network/model/attendance_get_all_entity.dart';
import '../../common/style/app_text.dart';
import '../../common/style/standard_text.dart';
import '../../common/widgets/custom_calendar.dart';
import '../../common/widgets/custom_drop_field.dart';
import 'bloc/attendance_cubit.dart';
import 'bloc/attendance_state.dart';
import 'widget/attendance_report_card.dart';

/// Матрица присутствия
class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  bool edit = false;
  late AttendanceGetAllAllAttendanceEntity sortList;

  @override
  void initState() {
    context.read<AttendanceCubit>().loadData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: AppText(text: "Лист присутствия"), actions: [
        IconButton(
            icon: SvgPicture.asset("assets/icons/edit.svg"),
            onPressed: () => setState(() => edit = true))
      ]),
      body: BlocBuilder<AttendanceCubit, AttendanceState>(
        builder: (context, state) {
          return state.allAttendance.when(
              idle: () => const LoadingAnimation(),
              loading: () => const LoadingAnimation(),
              error: (err) => const Center(
                    child: StandardText(
                        text: "Ошибка при загрузке данных, попробуйте снова"),
                  ),
              data: (data) {
                sortList = data[state.division];

                return SingleChildScrollView(
                    child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // выбор дивизиона
                              CustomDropdownButtonFormField(
                                  size:
                                      MediaQuery.of(context).size.width * 3 / 4,
                                  dropFirstIndex: state.division,
                                  dropList: data.map((el) => el.name).toList(),
                                  onChanged: (index) => {
                                        edit = false,
                                        context
                                            .read<AttendanceCubit>()
                                            .updateDivision(index),
                                        setState(() {})
                                      }),
                              // календарь
                              CustomCalendar(
                                onSelectedDay: (selectedDay) {
                                  edit = false;
                                  context
                                      .read<AttendanceCubit>()
                                      .selectedDay(selectedDay);

                                  // print(sortList);
                                  // print(state.selectedDay);
                                  // print(state.division);
                                  // print(focusDay);
                                  // print(sortList.attendance
                                  //     .where((a) =>
                                  //         DateTime.parse(a.day).day ==
                                  //         state.selectedDay.day)
                                  //     .toList());
                                },
                                onPageChanged: (monthSelectedDay) async {
                                  edit = false;
                                  await context
                                      .read<AttendanceCubit>()
                                      .selectedDay(monthSelectedDay);
                                  await context
                                      .read<AttendanceCubit>()
                                      .loadData(month: monthSelectedDay.month);
                                },
                              ),
                              // табличка для заполнения
                              AttendanceReportCard(
                                  member: sortList.members,
                                  sortList: sortList.attendance
                                      .where((a) =>
                                          DateTime.parse(a.day).day ==
                                          state.selectedDay.day)
                                      .toList(),
                                  edit: edit,
                                  division: state.division,
                                  context: context,
                                  closeEdit: () => setState(() => edit = false))
                            ])));
              });
        },
      ),
    );
  }
}
