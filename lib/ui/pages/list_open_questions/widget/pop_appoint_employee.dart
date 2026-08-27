import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/network/model/listquestions_get_all_entity.dart';
import 'package:lean_production/ui/common/widgets/search_widget.dart';

import '../../../../main.dart';
import '../../../common/style/title_text.dart';
import '../../../common/widgets/alert_dialog.dart';
import '../../../common/widgets/navigation_button.dart';
import '../bloc/list_questions_cubit.dart';

/// окно назначения вопроса на сотрудника
class PopAppointEmployee extends StatefulWidget {
  const PopAppointEmployee({
    super.key,
    required this.allUser,
    required this.GUID,
  });

  final List<ListquestionsGetAllAllUserEntity> allUser;
  final String GUID;

  @override
  State<PopAppointEmployee> createState() => _PopAppointEmployeeState();
}

class _PopAppointEmployeeState extends State<PopAppointEmployee> {
  TextEditingController controller = TextEditingController();
  late List<ListquestionsGetAllAllUserEntity> sortList = [];

  @override
  void initState() {
    sortList = widget.allUser;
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
        setState(() {});
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomAlertDialog(
        title: "Выберите сотрудника",
        child: Padding(
          padding: const EdgeInsets.all(5),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(2),
                  child: SearchWidget(
                    controller: controller,
                    newValue: (text) => controller.text = text,
                  ),
                ),
                Expanded(
                    child: SingleChildScrollView(
                  child: Column(
                      children: List.generate(
                    widget.allUser.length,
                    (index) => Padding(
                      padding: const EdgeInsets.all(4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Expanded(
                              child: Padding(
                            padding: const EdgeInsets.all(4),
                            child:
                                TitleText(text: widget.allUser[index].fullName),
                          )),
                          buttonForward("Назначить", () {
                            navigatorKey.currentState?.pop();
                            BlocProvider.of<ListQuestionsCubit>(context)
                                .assignQuestions(
                              widget.GUID,
                              widget.allUser[index].GUID,
                            );
                          })
                        ],
                      ),
                    ),
                  )),
                )),
                buttonCancel()
              ]),
        ));
  }
}
