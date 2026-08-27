import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lean_production/ui/common/style/title_text.dart';
import 'package:lean_production/ui/common/values/colors.dart';
import 'package:lean_production/ui/common/widgets/custom_drop_field.dart';
import 'package:lean_production/ui/common/widgets/loading.dart';

import '../../../main.dart';
import '../../../network/model/user_get_admin_entity.dart';
import '../../common/style/app_text.dart';
import '../../common/style/standard_text.dart';
import '../../common/widgets/navigation_button.dart';
import '../../common/widgets/flutter_toast.dart';
import 'bloc/adm_cubit.dart';
import 'bloc/adm_state.dart';
import 'widget/add_employee.dart';
import 'widget/adm_card.dart';
import 'widget/create_shift.dart';

/// Редактирования конкретного пользака
class EditAdmPage extends StatefulWidget {
  const EditAdmPage({super.key});

  @override
  State<EditAdmPage> createState() => _EditAdmPageState();
}

class _EditAdmPageState extends State<EditAdmPage> {
  late UserGetAdminAllUsesEntity selectEl;

  @override
  void initState() {
    super.initState();

    final admCubit = context.read<AdmCubit>();
    admCubit.state.allUses
        .whenOrNull(data: (data) => selectEl = data[admCubit.state.selectEl]);
  }

  @override
  Widget build(BuildContext context) {
    final double size = MediaQuery.of(context).size.width * 3 / 4;
    return Scaffold(
      appBar: AppBar(
          leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                context.read<AdmCubit>().loadData();
                navigatorKey.currentState?.pop();
              }),
          title: AppText(text: "Режим редактирования")),
      body: BlocConsumer<AdmCubit, AdmState>(
        listener: (context, state) {},
        builder: (context, state) {
          return state.allUses.when(
            idle: () => const LoadingAnimation(),
            loading: () => const LoadingAnimation(),
            error: (err) => const Center(
              child: StandardText(
                  text: "Ошибка при загрузке данных, попробуйте снова"),
            ),
              data: (data) {
                return Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: CustomDropdownButtonFormField(
                          labelText: "Сотрудник",
                          dropFirstIndex: 0,
                          dropList: [selectEl.fullName],
                          onChanged: (int onChanged) {},
                          size: size,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: CustomDropdownButtonFormField(
                            labelText: "Роль",
                            size: size,
                            dropList:
                                state.allRole.map((el) => el.name).toList(),
                            dropFirstIndex: state.allRole
                                .map((el) => el.id)
                                .toList()
                                .indexOf(selectEl.role.id),
                            onChanged: (int onChanged) {
                              selectEl.role.name =
                                  state.allRole[onChanged].name;
                              selectEl.role.id = state.allRole[onChanged].id;
                            }),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: CustomDropdownButtonFormField(
                            labelText: "Участок",
                            size: size,
                            dropList:
                                state.allDivision.map((el) => el.name).toList(),
                            dropFirstIndex: state.allDivision
                                .map((el) => el.id)
                                .toList()
                                .indexOf(selectEl.division.id),
                            onChanged: (int onChanged) {
                              selectEl.division.name =
                                  state.allDivision[onChanged].name;
                              selectEl.division.id =
                                  state.allDivision[onChanged].id;
                            }),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: CustomDropdownButtonFormField(
                            labelText: "Смена",
                            size: size,
                            dropList: ["+ Добавить "] +
                                state.allShift.map((el) => el.name).toList(),
                            dropFirstIndex: state.allShift
                                    .map((el) => el.id)
                                    .toList()
                                    .indexOf(selectEl.shift.id) +
                                1,
                            onChanged: (int onChanged) {
                              onChanged = onChanged - 1;
                              if (onChanged == -1) {
                                        showDialog(
                                            context: context,
                                            builder: (BuildContext builder) {
                                              return CreateNewShiftDialog(
                                                  onPressed: (String newShift) {
                                                if (newShift
                                                    .trim()
                                                    .isNotEmpty) {
                                                  setState(() {
                                                    state.allShift.add(
                                                        UserGetAdminAllShiftEntity(
                                                      id: -1,
                                                      name: newShift,
                                                    ));
                                                    selectEl.shift.name = state
                                                        .allShift[state.allShift
                                                                .length -
                                                            1]
                                                        .name;
                                                    selectEl.shift.id = state
                                                        .allShift[state.allShift
                                                                .length -
                                                            1]
                                                        .id;
                                                  });
                                                } else {
                                                  toastInfo(
                                                      msg:
                                                          "Не может быть пустым");
                                                }
                                              });
                                            });
                                      } else {
                                        selectEl.shift.name =
                                            state.allShift[onChanged].name;
                                        selectEl.shift.id =
                                    state.allShift[onChanged].id;
                              }
                            }),
                      ),
                      const SizedBox(height: 10),
                      Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 5,
                          ),
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const TitleText(text: "Сотрудники"),
                                GestureDetector(
                                  onTap: () {
                                              showDialog<void>(
                                                context: context,
                                                builder: (BuildContext
                                                    dialogContext) {
                                                  return AddEmployee(
                                                    onChanged: (bool check,
                                                            String GUID) =>
                                                        setState(() {
                                                      print(check);
                                                      print(GUID);

                                                      check
                                                          ? selectEl
                                                              .userEmployee
                                                              .add(GUID)
                                                          : selectEl
                                                              .userEmployee
                                                              .remove(GUID);
                                                    }),
                                                    allUser: data,
                                                    selectUser: selectEl,
                                                  );
                                                },
                                              );
                                            },
                                            child: const StandardText(
                                              text: "+ Добавить",
                                              color: AppColors.mainKsc,
                                              size: 16,
                                            ))
                                      ])),
                              Expanded(
                                  child: Stack(children: [
                                SingleChildScrollView(
                                    child: Column(children: [
                                  if (selectEl.userEmployee.isNotEmpty)
                                    ...List.generate(
                                        selectEl.userEmployee.length, (index) {
                                      final userData = data
                                          .where((el) =>
                                              el.GUID ==
                                              selectEl.userEmployee[index])
                                          .toList();

                                      // обработка если тип сам себя как то выбрал
                                      // и тут уже никак не реально мы просто скипаем руками
                                      if (userData.isNotEmpty) {
                                        return AdmCard(
                                            data: selectEl.userEmployee,
                                            dataIndex: userData.first,
                                            allRole: state.allRole,
                                            allDivision: state.allDivision,
                                            allShift: state.allShift,
                                            icon: SvgPicture.asset(
                                                "assets/icons/trash.svg",
                                                color: AppColors.fieldText),
                                            onPressed: () => setState(() =>
                                                selectEl.userEmployee.remove(
                                                    selectEl
                                                        .userEmployee[index])));
                                      } else {
                                        return const SizedBox();
                                      }
                                    }),
                                  const SizedBox(height: 100)
                                ])),
                                Column(
                                    verticalDirection: VerticalDirection.up,
                                    children: [
                                      SizedBox(
                                          width: double.infinity,
                                          child: buttonForward("Сохранить", radius: 20,
                                      () {
                                    context
                                        .read<AdmCubit>()
                                        .saveEditUser(selectEl);
                                    navigatorKey.currentState?.pop();
                                          }))
                                    ])
                              ]))
                            ]));
                  });
            }));
  }
}

