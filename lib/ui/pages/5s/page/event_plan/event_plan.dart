import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/global.dart';
import 'package:lean_production/ui/common/widgets/navigation_button.dart';
import 'package:lean_production/ui/common/widgets/custom_calendar.dart';
import 'package:lean_production/ui/common/widgets/loading.dart';
import 'package:lean_production/ui/pages/5s/common/class/assignment_remove.dart';

import '../../../../../main.dart';
import '../../../../common/routes/names.dart';
import '../../../../common/style/app_text.dart';
import '../../../../common/style/standard_text.dart';
import '../../../../common/values/colors.dart';
import '../../../../common/widgets/alert_dialog.dart';
import '../../../../common/widgets/card.dart';
import 'bloc/event_plan_cubit.dart';
import 'bloc/event_plan_state.dart';

/// Тестирования созданные на основе коментариев пройденых тестов
class EventPlanPage extends StatefulWidget {
  const EventPlanPage({super.key});

  @override
  State<EventPlanPage> createState() => _EventPlanPageState();
}

class _EventPlanPageState extends State<EventPlanPage> {
  int currentPageIndex = 0;
  int subMenusCurrentPageIndex = 0;
  DateTime selectedDay = DateTime.now();

  @override
  void initState() {
    context.read<EventPlanCubit>().loadData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: AppText(text: "План мероприятий")),
      body: BlocBuilder<EventPlanCubit, EventPlanState>(
        builder: (context, state) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // навигация
                SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                        children: List.generate(
                            state.buttonNavigateName.length,
                            (index) => buttonForward(
                                state.buttonNavigateName[index],
                                color: currentPageIndex == index
                                    ? AppColors.mainKsc
                                    : AppColors.white,
                                colorTxt: currentPageIndex == index
                                    ? AppColors.white
                                    : Colors.black,
                                elevation: currentPageIndex == index ? 0 : 1,
                                radius: 15,
                                () => setState(
                                    () => currentPageIndex = index))))),
                if (currentPageIndex == 0)
                //страница назначенных
                  state.assigned.when(
                    idle: () => const LoadingAnimation(),
                    loading: () => const LoadingAnimation(),
                    error: (err) => const Center(
                      child: StandardText(
                          text: "Ошибка при загрузке данных, попробуйте снова"),
                    ),
                    data: (data) => Column(
                      children: List.generate(
                        data.length,
                        (index) => state.role < 3
                            ? AuditCard(
                                name: data[index].testName,
                                userName: data[index].userName,
                                level: data[index].testLevel,
                                time: data[index].createdAt,
                                openTime: data[index].openAt,
                                onPressed: () {
                                  // DateTime openAtDate =
                                  //     DateTime.parse(data[index].openAt);
                                  // DateTime now = DateTime.now();

                                  navigatorKey.currentState?.pushNamed(
                                    AppRoutes.S_POOL,
                                    arguments: {
                                      "save": true,
                                      "testId": data[index].id,
                                      "testGUID": data[index].testGUID,
                                      "divisionId": context.read<EventPlanCubit>().state.divisionId,
                                    },
                                  );
                                })
                            : AssignedCard(
                                employeeName: data[index].employeeName,
                                testName: data[index].testName,
                                testLevel: data[index].testLevel,
                                time: data[index].createdAt,
                                openTime: data[index].openAt,
                                onPressed: () {
                                  //снятие
                                  context
                                      .read<EventPlanCubit>()
                                      .assignRemoveTest([
                                    AssignmentRemoveClass(
                                        testId: data[index].id.toString())
                                  ]);
                                }),
                      ),
                    ),
                  )
                else if (currentPageIndex == 1) ...[
                  //страница пройденных
                  if (state.role > 1)
                    SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                            children: List.generate(
                                state.subMenusButtonNavigateName.length,
                                (index) => buttonForward(
                                    state.subMenusButtonNavigateName[index],
                                    color: subMenusCurrentPageIndex == index
                                        ? AppColors.mainKsc
                                        : AppColors.white,
                                    colorTxt: subMenusCurrentPageIndex == index
                                        ? AppColors.white
                                        : Colors.black,
                                    elevation: subMenusCurrentPageIndex == index
                                        ? 1
                                        : 2,
                                    radius: 15,
                                    () => setState(() =>
                                        subMenusCurrentPageIndex = index))))),
                  if (subMenusCurrentPageIndex == 0)
                    //страница пройденных мной
                    state.passedMy.when(
                        idle: () => const LoadingAnimation(),
                        loading: () => const LoadingAnimation(),
                        error: (err) => const Center(
                              child: StandardText(
                                  text:
                                      "Ошибка при загрузке данных, попробуйте снова"),
                            ),
                        data: (data) => Column(
                            children: List.generate(
                                data.length,
                                (index) => PassedCard(
                                      name: data[index].testName,
                                      level: data[index].testLevel,
                                      createdAt: data[index].createdAt,
                                      openAt: data[index].openAt,
                                      resultValue: data[index].resultValue,
                                      resultDetails: data[index].testPassed,
                                      userName: data[index].employeeName,
                                    )))),
                  if (subMenusCurrentPageIndex == 1)
                    //страница пройденных подчененных
                    state.passedEmp.when(
                        idle: () => const LoadingAnimation(),
                        loading: () => const LoadingAnimation(),
                        error: (err) => const Center(
                            child: StandardText(
                                text:
                                    "Ошибка при загрузке данных, попробуйте снова")),
                        data: (data) => Column(
                            children: List.generate(
                                data.length,
                                (index) => PassedCard(
                                      name: data[index].testName,
                                      level: data[index].testLevel,
                                      createdAt: data[index].createdAt,
                                      openAt: data[index].openAt,
                                      resultValue: data[index].resultValue,
                                      resultDetails: data[index].testPassed,
                                      userName: data[index].employeeName,
                                    ))))
                ]
              ],
            ),
          );
        },
      ),
    );
  }
}
