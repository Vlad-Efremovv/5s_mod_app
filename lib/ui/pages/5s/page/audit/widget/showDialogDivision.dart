import 'package:flutter/material.dart';
import 'package:lean_production/ui/common/widgets/alert_dialog.dart';
import 'package:lean_production/ui/common/widgets/navigation_button.dart';

import '../../../../../../network/model/audit_get_audits_and_passed_entity.dart';
import '../../../../../common/values/colors.dart';

/// Окна для выбора дивизиона для прохождения аудита эксперта
class AuditDivision extends StatefulWidget {
  final List<AuditGetAuditsAndPassedAllDivisionEntity> allDivision;
  final Function(int) onPressed;

  const AuditDivision({
    super.key,
    required this.allDivision,
    required this.onPressed,
  });

  @override
  State<AuditDivision> createState() => AuditDivisionState();
}

class AuditDivisionState extends State<AuditDivision> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomAlertDialog(
      title: "Выберите",
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                  ...List.generate(
                      widget.allDivision.length,
                      (index) => buttonForward(widget.allDivision[index].name,
                          () => widget.onPressed(widget.allDivision[index].id),
                          color: AppColors.buttonDisabled,
                          colorTxt: AppColors.fieldText))
                ])),
            Center(child: buttonCancel()),
          ],
        ),
      ),
    );
  }
}
