import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:lean_production/ui/common/values/colors.dart';
import 'package:lean_production/ui/common/widgets/card.dart';

import '../../../../../main.dart';
import '../../../../../network/model/audit_get_audits_and_passed_entity.dart';
import '../../../../common/routes/names.dart';
import '../../../../common/style/app_text.dart';
import '../../../../common/style/standard_text.dart';
import '../../../../common/widgets/navigation_button.dart';
import '../../../../common/widgets/loading.dart';
import '../common/widget/employee_selection_dialog.dart';
import 'bloc/audit_cubit.dart';
import 'bloc/audit_state.dart';
import 'widget/showDialogDivision.dart';

/// Раздел для прохождение тестирований (10 вопросов)
/// на повышение (понижение) уровня 5с дивизиона
/// для мастера пробный
/// эсперт финальный
class AuditPage extends StatefulWidget {
  const AuditPage({super.key});

  @override
  State<AuditPage> createState() => _AuditPageState();
}

class _AuditPageState extends State<AuditPage> {
  int currentPageIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<AuditCubit>().loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: AppText(text: 'Аудит')),
      body: BlocConsumer<AuditCubit, AuditState>(
        listener: (context, state) {},
        builder: (context, state) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ///навигация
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
                  // доступные тестирования
                  state.allAudit.when(
                      idle: () => const LoadingAnimation(),
                      loading: () => const LoadingAnimation(),
                      error: (err) => Center(
                            child: StandardText(
                                text:
                                    "Ошибка при загрузке данных, попробуйте снова"),
                          ),
                      data: (data) => SingleChildScrollView(
                          child: Column(
                              children: List.generate(
                                  data.length,
                                  (index) => AuditCard(
                                      name: data[index].testName,
                                      level: data[index].testLevel,
                                      time: null,
                                      onPressed: () {
                                        if (state.role > 2) {
                                          showDialog(
                                              context: context,
                                              builder: (context) {
                                                return AuditDivision(
                                                    allDivision:
                                                        state.allDivision,
                                                    onPressed:
                                                        (int divisionId) {
                                                      // print(state.allDivision
                                                      //     .where((el) =>
                                                      //         el.id ==
                                                      //         divisionId)
                                                      //     .first
                                                      //     .name);
                                                      // print(divisionId);
                                                      navigatorKey.currentState
                                                          ?.pop();
                                                      navigatorKey.currentState
                                                          ?.pushNamed(
                                                              AppRoutes.S_POOL,
                                                              arguments: {
                                                            "type": 0,
                                                            "save": true,
                                                            "testLevel":
                                                                data[index]
                                                                    .testLevel,
                                                            "divisionId":
                                                                divisionId,
                                                          });
                                                    });
                                              });
                                        } else {
                                          navigatorKey.currentState?.pushNamed(
                                            AppRoutes.S_POOL,
                                            arguments: {
                                              "type": 0,
                                              "save": false,
                                              "testLevel":
                                                  data[index].testLevel,
                                              "testLevel": state.divisionId,
                                            },
                                          );
                                          context.read<AuditCubit>().close();
                                        }
                                      })))))
                else if (currentPageIndex == 1)
                  // Пройденые тестирования
                  state.passedAudit.when(
                    idle: () => const LoadingAnimation(),
                    loading: () => const LoadingAnimation(),
                    error: (err) => Center(
                      child: StandardText(
                          text: "Ошибка при загрузке данных, попробуйте снова"),
                    ),
                    data: (data) => SingleChildScrollView(
                        child: Column(
                      children: List.generate(
                          data.length,
                          (index) => Slidable(
                                endActionPane: state.role != 1
                                    ? ActionPane(
                                        extentRatio: 0.7,
                                        motion: const ScrollMotion(),
                                        children: [
                                            SlidableAction(
                                              flex: 2,
                                              onPressed:
                                                  (customSlidableAction) {
                                                state.employee.mapOrNull(
                                                    data: (emp) =>
                                                        showDialogEmp(
                                                          context,
                                                          emp.data,
                                                          data[index].id,
                                                        ));
                                              },
                                              backgroundColor:
                                                  AppColors.mainKsc,
                                              foregroundColor: Colors.white,
                                              icon: Icons.edit,
                                              label: 'Сформировать план',
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                          ])
                                    : null,
                                child: PassedCard(
                                  name: data[index].testName,
                                  level: data[index].testLevel,
                                  createdAt: data[index].createdAt,
                                  resultValue: data[index].resultValue,
                                  resultDetails: data[index].resultDetails,
                                  userName: data[index].userName,
                                ),
                              )),
                    )),
                  )
              ],
            ),
          );
        },
      ),
    );
  }

  /// Окно для формарования плана мп
  Future<dynamic> showDialogEmp(
    BuildContext context,
    List<AuditGetAuditsAndPassedEmployeeEntity> employee,
    int testId,
  ) {
    return showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return EmployeeSelectionDialog(
          employeesName: employee.map((el) => el.fullName).toList(),
          employeesGUID: employee.map((el) => el.GUID).toList(),
          selfPurpose: false,
          testId: testId,
          onChanged: (Map<String, Object> data) async {
            print(data);
            navigatorKey.currentState?.pop();
            await context.read<AuditCubit>().generateEventPlan(data);
          },
        );
      },
    );
  }
}
