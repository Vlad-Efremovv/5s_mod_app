import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/ui/common/widgets/navigation_button.dart';
import 'package:lean_production/ui/common/widgets/custom_text_field.dart';
import 'package:lean_production/ui/common/widgets/flutter_toast.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../../../main.dart';
import '../../../common/widgets/alert_dialog.dart';
import '../bloc/phone_cubit.dart';

class ReportDialog extends StatefulWidget {
  @override
  _ReportDialogState createState() => _ReportDialogState();
}

class _ReportDialogState extends State<ReportDialog> {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController birthdayController = TextEditingController();
  final TextEditingController problemController = TextEditingController();

  @override
  void dispose() {
    // Закрываем контроллеры, чтобы избежать утечек памяти
    phoneController.dispose();
    emailController.dispose();
    birthdayController.dispose();
    problemController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
        child: CustomAlertDialog(
            title: "Служба поддержки",
            child: SingleChildScrollView(
                child: Column(children: [
              // SizedBox(height: 10),
              // StandardText(
              //     text:
              //         "По окончанию вы получите сообщение по указаному номеру телефона"),
              Padding(
                padding: const EdgeInsets.all(10),
                child: CustomTextFielders(
                  controller: phoneController,
                  hintText: "Номер телефона",
                  textInputType: TextInputType.phone,
                  inputFormatters: [
                    MaskTextInputFormatter(
                      mask: '+7 (###) ###-##-##',
                      filter: {"#": RegExp(r'[0-9]')},
                      type: MaskAutoCompletionType.lazy,
                    ),
                  ],
                  newValue: (value) => phoneController.text = value,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: CustomTextFielders(
                  controller: emailController,
                  hintText: "Email (ФИО)",
                  textInputType: TextInputType.text,
                  newValue: (value) => emailController.text = value,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: CustomTextFielders(
                  controller: birthdayController,
                  hintText: "Дата рождения",
                  textInputType: TextInputType.number,
                  inputFormatters: [
                    MaskTextInputFormatter(
                      mask: '##.##.####',
                      filter: {"#": RegExp(r'[0-9]')},
                      type: MaskAutoCompletionType.lazy,
                    ),
                  ],
                  newValue: (value) => birthdayController.text = value,
                ),
              ),
              Padding(
                  padding: const EdgeInsets.all(10),
                  child: CustomTextFielders(
                      controller: problemController,
                      hintText: "Дополнительная информация",
                      textInputType: TextInputType.text,
                      newValue: (value) => problemController.text = value)),
              Row(children: [
                Expanded(child: buttonCancel()),
                Expanded(
                    child: buttonForward("Отправить", () {
                  if (phoneController.text.length == 18 &&
                      emailController.text != '' &&
                      birthdayController.text.length == 10) {
                    navigatorKey.currentState?.pop();
                    context.read<PhoneCubit>().report(
                          phone: phoneController.text,
                          email: emailController.text,
                          birthday: birthdayController.text,
                          problem: problemController.text,
                        );
                  } else {
                    toastInfo(msg: "Заполнить все поля");
                  }
                }))
              ])
            ]))));
  }
}
