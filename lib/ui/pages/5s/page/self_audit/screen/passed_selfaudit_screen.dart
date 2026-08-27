import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:lean_production/ui/common/widgets/card.dart';
import 'package:lean_production/ui/pages/5s/page/self_audit/bloc/selfaudit_state.dart';

class PassedAuditScreen extends StatelessWidget {
  final SelfAuditState state;
  final Function actionPane;

  ///Результаты моих тестов
  const PassedAuditScreen(
      {super.key, required this.state, required this.actionPane});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
          state.passedSelfAudit.length,
          (index) => Slidable(
                endActionPane: state.roleId != 1
                    ? actionPane(state, context, state.passedSelfAudit, index)
                    : null,
                child: PassedCard(
                  name: state.passedSelfAudit[index].testName,
                  level: state.passedSelfAudit[index].testLevel,
                  createdAt: state.passedSelfAudit[index].createdAt,
                  resultValue: state.passedSelfAudit[index].resultValue,
                  resultDetails: state.passedSelfAudit[index].resultDetails,
                  userName: state.passedSelfAudit[index].employeeName,
                ),
              )),
    );
  }
}
