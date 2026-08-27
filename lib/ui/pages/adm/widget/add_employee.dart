import 'package:flutter/material.dart';
import 'package:lean_production/network/model/user_get_admin_entity.dart';

import '../../../common/style/standard_text.dart';
import '../../../common/style/title_text.dart';
import '../../../common/widgets/alert_dialog.dart';
import '../../../common/widgets/navigation_button.dart';
import '../../../common/widgets/card.dart';
import '../../../common/widgets/custom_check_box.dart';
import '../../../common/widgets/search_widget.dart';

/// добавление подченного для потрудника
class AddEmployee extends StatefulWidget {
  final Function(bool check, String GUID) onChanged;
  final List<UserGetAdminAllUsesEntity> allUser;
  final UserGetAdminAllUsesEntity selectUser;

  const AddEmployee({
    super.key,
    required this.onChanged,
    required this.allUser,
    required this.selectUser,
  });

  @override
  _AddEmployeeState createState() => _AddEmployeeState();
}

class _AddEmployeeState extends State<AddEmployee> {
  TextEditingController controller = TextEditingController();
  late List<UserGetAdminAllUsesEntity> sortList = [];
  ScrollController horizontalScrollController = ScrollController();

  @override
  void initState() {
    sortList = widget.allUser;
    sortList.remove(widget.selectUser);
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
    return CustomAlertDialog(
      title: "Сотрудники",
      child: Container(
        constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 3 / 4),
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
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(sortList.length, (index) {
                    return CustomCard(
                        widths: double.infinity,
                        child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: Row(children: [
                              CustomCheckBox(
                                  value: widget.selectUser.userEmployee
                                      .contains(sortList[index].GUID),
                                  onChanged: (bool check) =>
                                      widget.onChanged(check, sortList[index].GUID)),
                              Expanded(
                                  child: Column(children: [
                                TitleText(text: widget.allUser[index].fullName),
                                const SizedBox(height: 5),
                                StandardText(
                                    text: widget.allUser[index].division.name),
                                const SizedBox(height: 5),
                                StandardText(
                                    text: widget.allUser[index].shift.name)
                              ]))
                            ])));
                          })))),
              buttonCancel()
            ])));
  }
}
