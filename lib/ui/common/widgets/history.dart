import 'package:flutter/material.dart';
import 'package:lean_production/ui/common/style/app_text.dart';
import 'package:lean_production/ui/common/widgets/alert_dialog.dart';
import 'package:lean_production/ui/common/widgets/navigation_button.dart';
import 'package:lean_production/ui/common/widgets/card.dart';

import '../style/standard_text.dart';

class History extends StatefulWidget {
  final List history;
  final Function() onPressed;
  final bool detailInfo;

  /// отображает историю аудитов дивизиона в разделе профиля
  const History({
    super.key,
    required this.history,
    required this.onPressed,
    required this.detailInfo,
  });

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {
  @override
  Widget build(BuildContext context) {
    widget.history.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: widget.onPressed,
        ),
        title: AppText(text: 'История'),
        actions: [
          IconButton(
              onPressed: () {
                showDialog(
                    context: context,
                    builder: (BuildContext dialogContext) {
                      return CustomAlertDialog(
                        title: "Соответствие\nуровней 5C",
                        child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(height: 5),
                              ...List.generate(
                                  5,
                                  (index) => Padding(
                                        padding: const EdgeInsets.all(5),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            StandardText(
                                                text:
                                                    "${index + 1} уровень ${index == 4 ? 28 : 25} - 30"),
                                          ],
                                        ),
                                      )),
                              buttonCancel()
                            ]),
                      );
                    });
              },
              icon: Icon(Icons.info_outline))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                  widget.history.length,
                  (index) => PassedCard(
                        name: widget.history[index].testName,
                        level: widget.history[index].testLevel,
                        createdAt: widget.history[index].createdAt,
                        resultValue: widget.history[index].resultValue,
                        resultDetails: widget.history[index].resultDetails,
                        userName: widget.history[index].userName,
                        detailInfo: widget.detailInfo,
                      ))),
        ),
      ),
    );
  }
}
