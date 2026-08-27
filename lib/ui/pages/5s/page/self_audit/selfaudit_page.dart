import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:lean_production/network/model/audit_get_self_audits_and_passed_entity.dart';
import 'package:lean_production/ui/pages/5s/common/class/assignment_remove.dart';
import 'package:lean_production/ui/pages/5s/page/questionnaire_form/export.dart';
import 'package:lean_production/ui/pages/5s/page/self_audit/screen/employee_assign_done_screen.dart';
import 'package:lean_production/ui/pages/5s/page/self_audit/screen/employee_screen.dart';
import 'package:lean_production/ui/pages/5s/page/self_audit/screen/passed_selfaudit_screen.dart';

import '../../../../common/style/app_text.dart';
import '../common/widget/employee_selection_dialog.dart';
import 'bloc/selfaudit_cubit.dart';
import 'bloc/selfaudit_state.dart';
import 'screen/test_screen.dart';
import 'service/generate_excel_file.dart';

/// Раздел для прохождения самоаудитов (тестирования из 4 вопросов)
/// операторы проходят назаченные + просмотр результатов
/// для мастеров добавляется постоянные тестирования (1-3 уровень) +
/// назначение тестов на подчиненных и редактирование их
class SelfAuditPage extends StatefulWidget {
  const SelfAuditPage({super.key});

  @override
  State<SelfAuditPage> createState() => _SelfAuditPageState();
}

class _SelfAuditPageState extends State<SelfAuditPage> {
  int currentPageIndex = 0;

  @override
  void initState() {
    context.read<SelfAuditCubit>().loadData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppText(text: "Самоаудит"),
        actions: [
          // кнопка для формарования Excel отчета по результатам Само
          if (currentPageIndex == 3)
            IconButton(
                icon: Icon(Icons.share),
                onPressed: () async {
                  await context
                      .read<SelfAuditCubit>()
                      .state
                      .mainStateLoading
                      .whenOrNull(data: (_) async {
                    toastInfo(msg: "Файл формируется");

                    String userName = (await Global.secureStorageService
                            .readSecureData("fullName"))
                        .toString();
                    String userDivision = (await Global.secureStorageService
                            .readSecureData("division"))
                        .toString();

                    await generateExcelFile(
                      employee: context.read<SelfAuditCubit>().state.employee,
                      employeeAssign:
                          context.read<SelfAuditCubit>().state.employeeAssign,
                      employeeDone:
                          context.read<SelfAuditCubit>().state.employeeDone,
                      userName: userName,
                      userDivision: userDivision,
                    );
                  });
                })
        ],
      ),
      body: BlocConsumer<SelfAuditCubit, SelfAuditState>(
        listener: (context, state) {},
        builder: (context, state) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                //навигация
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

                state.mainStateLoading.when(
                    idle: () => const LoadingAnimation(),
                    loading: () => const LoadingAnimation(),
                    error: (err) => const Center(
                          child: StandardText(
                              text:
                                  "Ошибка при загрузке данных, попробуйте снова"),
                        ),
                    data: (_) {
                      return Column(
                        children: [
                          /// мои назначенные
                          if (currentPageIndex == 0)
                            SelfAuditScreen(state: state)

                          ///Результаты
                          else if (currentPageIndex == 1)
                            PassedAuditScreen(
                                state: state, actionPane: planEvent)

                          ///Сотрудники
                          else if (currentPageIndex == 2)
                            EmployeeAssignmentScreen(
                              state: state,
                              assignRemoveTest:
                                  (List<AssignmentRemoveClass> map) => context
                                      .read<SelfAuditCubit>()
                                      .assignRemoveTest(map),
                            )

                          ///результаты подчиненных (+ Удаление)
                          else
                            EmployeeAssignmentsDoneScreen(
                              state: state,
                              actionPane: planEvent,
                            )
                        ],
                      );
                    }),
              ],
            ),
          );
        },
      ),
    );
  }

  ActionPane planEvent(
      SelfAuditState state, BuildContext context, List data, int index) {
    return ActionPane(
        extentRatio: 0.7,
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            flex: 2,
            onPressed: (customSlidableAction) {
              showDialogEmp(
                context,
                state.employee,
                data[index].id,
              );

              // state.employee.mapOrNull(
              //     data: (emp) => showDialogEmp(
              //           context,
              //           emp.data,
              //           data[index].id,
              //         ));
            },
            backgroundColor: AppColors.mainKsc,
            foregroundColor: Colors.white,
            icon: Icons.edit,
            label: 'Сформировать план',
            borderRadius: BorderRadius.circular(20),
          ),
        ]);
  }

  Future<dynamic> showDialogEmp(
    BuildContext context,
    List<AuditGetSelfAuditsAndPassedEmployeeEntity> employee,
    int testId,
  ) {
    return showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return EmployeeSelectionDialog(
          employeesName: employee.map((el) => el.fullName).toList(),
          employeesGUID: employee.map((el) => el.employeeGUID).toList(),
          testId: testId,
          selfPurpose: true,
          onChanged: (Map<String, Object> data) async {
            print(data);
            navigatorKey.currentState?.pop();
            await context.read<SelfAuditCubit>().generateEventPlan(data);
          },
        );
      },
    );
  }
}
