import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:lean_production/ui/common/routes/names.dart';
import 'package:lean_production/ui/common/style/data_style.dart';
import 'package:lean_production/ui/common/widgets/navigation_button.dart';
import 'package:lean_production/ui/common/widgets/custom_text_field.dart';
import 'package:lean_production/ui/common/widgets/loading.dart';

import '../../../main.dart';
import '../../../network/model/listquestions_get_all_entity.dart';
import '../../common/style/app_text.dart';
import '../../common/style/standard_text.dart';
import '../../common/values/colors.dart';
import '../../common/widgets/alert_dialog.dart';
import '../../common/widgets/card.dart';
import '../../common/widgets/search_widget.dart';
import 'bloc/list_questions_cubit.dart';
import 'bloc/list_questions_state.dart';
import 'constant/constant.dart';
import 'widget/info_pop.dart';
import 'widget/pop_appoint_employee.dart';

/// Лист открытых вопросов
/// создание вопроса или ошибки для руководсвто
/// (не пользуются даже)
class ListQuestionsPage extends StatefulWidget {
  const ListQuestionsPage({super.key});

  @override
  State<ListQuestionsPage> createState() => _ListQuestionsPageState();
}

class _ListQuestionsPageState extends State<ListQuestionsPage> {
  List<String> titleList = Table_Fields;

  TextEditingController controller = TextEditingController();
  TextEditingController updController = TextEditingController();

  late List<ListquestionsGetAllAllQuestionsEntity> sortList = [];

  int createQuestions = 0;

  int currentPageIndex = 0;

  @override
  void initState() {
    context.read<ListQuestionsCubit>().loadData();
    controller.addListener(() {
      if (controller.text.isNotEmpty) {
        sortList.sort((a, b) {
          bool containsA =
              a.subject.toLowerCase().contains(controller.text.toLowerCase());
          bool containsB =
              b.subject.toLowerCase().contains(controller.text.toLowerCase());
          if (containsA && !containsB) {
            return -1;
          } else if (!containsA && containsB) {
            return 1;
          } else {
            return 0;
          }
        });
        setState(() {});
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    updController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ListQuestionsCubit, ListQuestionsState>(
      listener: (BuildContext context, ListQuestionsState state) {},
      builder: (context, state) {
        return Scaffold(
            appBar: AppBar(
                title: AppText(text: "Лист открытых вопросов"),
                actions: [
                  if (state.isLoading)
                    const LoadingAnimation(
                        onlyIcon: true,
                        icon: Icon(Icons.refresh_outlined,
                            color: AppColors.buttonDefault))
                  else
                    IconButton(
                        icon: const Icon(Icons.info_outline),
                        onPressed: () {
                          showDialog(
                              context: context,
                              builder: (BuildContext context) => InfoPop());
                        })
                ]),
            body: state.listQuestions.when(
                idle: () => const LoadingAnimation(),
                loading: () => const LoadingAnimation(),
                error: (err) => const Center(
                    child: StandardText(
                        text: "Ошибка при загрузке данных, попробуйте снова")),
                data: (data) {
                  sortList =
                      currentPageIndex == 0 ? data : state.archiveListQuestions;
                  //sortList = data;
                  return Padding(
                      padding: const EdgeInsets.all(15),
                      child: SingleChildScrollView(
                          child: Column(children: [
                        Row(children: [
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
                                          elevation:
                                              currentPageIndex == index ? 0 : 1,
                                          radius: 15,
                                          () => setState(() =>
                                              currentPageIndex = index)))))
                        ]),
                        SearchWidget(
                          controller: controller,
                          newValue: (text) => controller.text = text,
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: buttonForward(
                              "Создать",
                              radius: 20,
                              () => navigatorKey.currentState
                                  ?.pushNamed(AppRoutes.CREATE_QUESTIONS)),
                        ),
                        ...List.generate(
                            sortList.length,
                            (index) => Slidable(
                                // сдвиги для взаимодействие с вопросами
                                endActionPane: _assignActionPane(
                                  index,
                                  state.roleId,
                                  context,
                                  state.userName,
                                  sortList[index],
                                  state.allUser,
                                ),

                                child: CustomCard(
                                    widths: double.infinity,
                                    borderColor: sortList[index].status == 0
                                        ? Colors.transparent
                                        : sortList[index].status == 1
                                            ? AppColors.mainKsc
                                            : AppColors.blueOK,
                                    borderWidths: 2.5,
                                    child: Padding(
                                      padding: const EdgeInsets.all(15),
                                      child: Column(children: [
                                        _row(
                                          titleList[0],
                                          sortList[index].status == 0
                                              ? "Создано"
                                              : sortList[index].status == 1
                                                  ? "В работе"
                                                  : "Выполнено",
                                        ),
                                        _row(titleList[1],
                                            sortList[index].subject),
                                        _row(titleList[2],
                                            sortList[index].proposal),
                                        _row(
                                            titleList[3],
                                            getDateFormat(
                                                sortList[index].createdAt)),
                                        _row(titleList[4],
                                            sortList[index].user.fullName),
                                        _row(
                                            titleList[5],
                                            sortList[index]
                                                    .employee
                                                    ?.fullName ??
                                                "не назначен"),
                                        if (sortList[index].comment != null &&
                                            sortList[index].comment != '')
                                          _row(titleList[6],
                                              sortList[index].comment ?? ''),
                                        if (sortList[index].files.isNotEmpty)
                                          _fileWidget(sortList, index)
                                      ]),
                                    ))))
                      ])));
                }));
      },
    );
  }

  /// скачивание файла если такой есть
  Row _fileWidget(
    List<ListquestionsGetAllAllQuestionsEntity> data,
    int index,
  ) {
    return Row(children: [
      Expanded(
          flex: 1, child: StandardText(text: titleList[6], color: Colors.grey)),
      Expanded(
          flex: 2,
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(
                  data[index].files.length,
                  (indexFile) => Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: InkWell(
                          onTap: () async {
                            await context.read<ListQuestionsCubit>().download(
                                data[index].GUID, data[index].files[indexFile]);
                          },
                          child: StandardText(
                              text: data[index].files[indexFile],
                              color: AppColors.blueOK,
                              textAlign: TextAlign.end))))))
    ]);
  }

  Padding _row(String titleList, String data) {
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Column(
          children: [
            Row(children: [
              Expanded(
                  flex: 1,
                  child: StandardText(
                    text: titleList,
                    color: Colors.grey,
                  )),
              Expanded(
                  flex: 2,
                  child: StandardText(
                    text: data,
                    textAlign: TextAlign.end,
                  ))
            ])
          ],
        ));
  }

  ActionPane _assignActionPane(
    int index,
    int roleId,
    BuildContext context,
    String userName,
    ListquestionsGetAllAllQuestionsEntity data,
    List<ListquestionsGetAllAllUserEntity> allUser,
  ) {
    final bool userTest = userName == data.user.userName && data.status != 2;
    final bool userRole = roleId > 2 && data.status != 2;
    final bool testDone =
        (roleId > 2 || data.employee?.userName == userName) && data.status == 1;
    final bool employeeTest =
        (data.employee?.userName == userName) && data.status != 2;

    List<SlidableAction> actions = [];

    if (userTest) {
      actions.add(
        SlidableAction(
          flex: 1,
          onPressed: (v) {
            context.read<ListQuestionsCubit>().selectQuestions(data);
            navigatorKey.currentState?.pushNamed(AppRoutes.CREATE_QUESTIONS,
                arguments: {"index": index});
          },
          backgroundColor: AppColors.mainKsc,
          foregroundColor: Colors.white,
          icon: Status_ToolDescription[0].key,
          label: Status_ToolDescription[0].value,
          borderRadius: BorderRadius.circular(20),
        ),
      );
    }
    if (employeeTest) {
      actions.add(
        SlidableAction(
          flex: 1,
          onPressed: (customSlidableAction) {
            context.read<ListQuestionsCubit>().selectQuestions(data);
            showDialog<void>(
                context: context,
                builder: (BuildContext dialogContext) {
                  return CustomAlertDialog(
                      title: "Добавьте комментарий",
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Padding(
                            padding: const EdgeInsets.all(15),
                            child: CustomTextFielders(
                                hintText: "Комментарий",
                                controller: updController,
                                newValue: (txt) => updController.text = txt)),
                        Row(children: [
                          buttonForward("Сохранить", () async {
                            await context
                                .read<ListQuestionsCubit>()
                                .saveQuestions(
                                  data.GUID,
                                  [],
                                  data.subject,
                                  data.proposal,
                                  comment: updController.text,
                                );
                            navigatorKey.currentState?.pop();
                          }),
                          buttonCancel()
                        ])
                      ]));
                });
          },
          backgroundColor: AppColors.mainKsc,
          foregroundColor: Colors.white,
          icon: Status_ToolDescription[1].key,
          label: Status_ToolDescription[1].value,
          borderRadius: BorderRadius.circular(20),
        ),
      );
    }
    if (userRole) {
      actions.add(
        SlidableAction(
          flex: 1,
          onPressed: (customSlidableAction) {
            showDialog(
                context: context,
                builder: (builder) =>
                    PopAppointEmployee(allUser: allUser, GUID: data.GUID));
          },
          backgroundColor: AppColors.mainKsc,
          foregroundColor: Colors.white,
          icon: Status_ToolDescription[2].key,
          label: Status_ToolDescription[2].value,
          borderRadius: BorderRadius.circular(20),
        ),
      );
    }
    if (testDone) {
      actions.add(
        SlidableAction(
          flex: 1,
          onPressed: (customSlidableAction) =>
              BlocProvider.of<ListQuestionsCubit>(context)
                  .noteStatusDone(data.GUID),
          backgroundColor: AppColors.mainKsc,
          foregroundColor: Colors.white,
          icon: Status_ToolDescription[3].key,
          label: Status_ToolDescription[3].value,
          borderRadius: BorderRadius.circular(20),
        ),
      );
    }
    if (roleId > 2) {
      actions.add(
        SlidableAction(
          flex: 1,
          onPressed: (customSlidableAction) =>
              BlocProvider.of<ListQuestionsCubit>(context)
                  .deleteQuestions(data.GUID),
          backgroundColor: AppColors.mainKsc,
          foregroundColor: Colors.white,
          icon: Status_ToolDescription[4].key,
          label: Status_ToolDescription[4].value,
          borderRadius: BorderRadius.circular(20),
        ),
      );
    }

    return ActionPane(
      extentRatio: actions.isEmpty ? 0.0001 : 0.9,
      motion: const ScrollMotion(),
      children: actions,
    );
  }
}
