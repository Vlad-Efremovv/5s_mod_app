import 'package:flutter/material.dart';

import '../../../common/widgets/alert_dialog.dart';
import '../../../common/widgets/navigation_button.dart';
import '../../../common/widgets/custom_text_field.dart';

/// Создание новой смены (бесполезная штука)
class CreateNewShiftDialog extends StatefulWidget {
  final Function(String newShift) onPressed;

  const CreateNewShiftDialog({super.key, required this.onPressed});

  @override
  _CreateNewShiftDialogState createState() => _CreateNewShiftDialogState();
}

class _CreateNewShiftDialogState extends State<CreateNewShiftDialog> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomAlertDialog(
      title: "Создать новую смену",
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextFielders(
              newValue: (text) {
                controller.text = text;
              },
              hintText: "Ночная смена",
              controller: controller,
            ),
            const SizedBox(height: 5),
            buttonForward("Создать", () {
              widget.onPressed(controller.text);
              Navigator.of(context).pop();
            }),
            buttonCancel(),
          ],
        ),
      ),
    );
  }
}
