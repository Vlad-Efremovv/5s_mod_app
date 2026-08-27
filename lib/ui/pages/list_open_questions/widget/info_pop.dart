
import 'package:flutter/material.dart';

import '../../../common/style/standard_text.dart';
import '../../../common/widgets/alert_dialog.dart';
import '../../../common/widgets/navigation_button.dart';
import '../constant/constant.dart';
import 'status_colored_square.dart';

/// поп инструментария этого раздела (свайпается)
class InfoPop extends StatefulWidget {
  @override
  _InfoPopState createState() => _InfoPopState();
}

class _InfoPopState extends State<InfoPop> {
  bool isNextLevel = false;

  void _handleSwipe(DragEndDetails details) {
    if (details.primaryVelocity! < 0) {
      // Свайп влево
      setState(() {
        isNextLevel = true;
      });
    } else if (details.primaryVelocity! > 0) {
      // Свайп вправо
      setState(() {
        isNextLevel = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onHorizontalDragEnd: _handleSwipe,
        child: CustomAlertDialog(
            title: !isNextLevel ? 'Статусы' : 'Инструменты',
            child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (isNextLevel)
                    ...List.generate(
                        Status_ToolDescription.length,
                            (index) => Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 15, vertical: 8),
                          child: Row(
                            children: [
                              Container(
                                  width: 20,
                                  height: 20,
                                  child: Icon(
                                      Status_ToolDescription[index].key)),
                              const Padding(
                                  padding: EdgeInsets.all(10),
                                  child: Text('-')),
                              StandardText(
                                  text: Status_ToolDescription[index].value)
                            ],
                          ),
                        )),
                  if (!isNextLevel)
                    StatusWidgetColoredSquare(
                        colorList: Status_ColorDescription),
                  buttonCancel()
                ])));
  }
}
