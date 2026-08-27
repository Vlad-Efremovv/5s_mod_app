import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lean_production/ui/common/widgets/loading.dart';

import '../../../main.dart';
import '../../../network/model/user_get_admin_entity.dart';
import '../../common/routes/names.dart';
import '../../common/style/app_text.dart';
import '../../common/style/standard_text.dart';
import '../../common/values/colors.dart';
import '../../common/widgets/search_widget.dart';
import 'bloc/adm_cubit.dart';
import 'bloc/adm_state.dart';
import 'widget/adm_card.dart';

/// Экран для редактирования пользователей
class AdmPage extends StatefulWidget {
  const AdmPage({super.key});

  @override
  State<AdmPage> createState() => _AdmPageState();
}

class _AdmPageState extends State<AdmPage> {
  TextEditingController controller = TextEditingController();
  late List<UserGetAdminAllUsesEntity> sortList = [];
  ScrollController horizontalScrollController = ScrollController();

  @override
  void initState() {
    context.read<AdmCubit>().loadData();
    controller.addListener(() {
      if (controller.text.isNotEmpty) {
        sortList.sort((a, b) {
          bool containsA =
              a.fullName.toLowerCase().contains(controller.text.toLowerCase());
          bool containsB =
              b.fullName.toLowerCase().contains(controller.text.toLowerCase());
          if (containsA && !containsB) {
            return -1;
          } else if (!containsA && containsB) {
            return 1;
          } else {
            return 0;
          }
        });

        horizontalScrollController.jumpTo(0);

        setState(() {});
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: AppText(text: "Администрирование")),
      body: BlocBuilder<AdmCubit, AdmState>(
        bloc: BlocProvider.of<AdmCubit>(context),
        builder: (context, state) {
          return state.allUses.when(
            idle: () => const LoadingAnimation(),
            loading: () => const LoadingAnimation(),
            error: (err) => const Center(
                child: StandardText(
                    text: "Ошибка при загрузке данных, попробуйте снова")),
              data: (data) {
                sortList = data;
                return Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      SearchWidget(
                        controller: controller,
                        newValue: (text) => controller.text = text,
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          controller: horizontalScrollController,
                          child: Column(
                              children: List.generate(
                                  sortList.length,
                                  (index) => AdmCard(
                                        data: List.from(sortList)
                                          ..removeAt(index),
                                        dataIndex: sortList[index],
                                        allRole: state.allRole,
                                        allDivision: state.allDivision,
                                        allShift: state.allShift,
                                        icon: SvgPicture.asset(
                                          "assets/icons/edit.svg",
                                          color: AppColors.fieldText,
                                        ),
                                        onPressed: () {
                                          context
                                              .read<AdmCubit>()
                                              .selectEl(index);
                                          navigatorKey.currentState
                                              ?.pushNamed(AppRoutes.ADM_EDIT);
                                        },
                                      ))),
                        ),
                      ),
                    ],
                  ),
                );
              });
        },
      ),
    );
  }
}


