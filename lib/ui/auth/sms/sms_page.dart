import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/ui/common/style/standard_text.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../../main.dart';
import '../../common/routes/names.dart';
import '../../common/style/title_text.dart';
import '../../common/values/colors.dart';
import 'bloc/sms_cubit.dart';
import 'bloc/sms_state.dart';

class SmsPage extends StatefulWidget {
  const SmsPage({super.key});

  @override
  State<SmsPage> createState() => _SmsPageState();
}

class _SmsPageState extends State<SmsPage> {
  TextEditingController textEditingController = TextEditingController();
  late StreamController<ErrorAnimationType> errorController;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    errorController = StreamController<ErrorAnimationType>();
    context.read<SmsCubit>().loadData();
  }

  @override
  void dispose() {
    textEditingController.dispose();
    errorController.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(),
        body: BlocConsumer<SmsCubit, SmsState>(listener: (context, state) {
          state.sms.whenOrNull(
            data: (data) =>
                navigatorKey.currentState?.pushNamed(AppRoutes.AUTH_PIN),
          );
        }, builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const TitleText(
                text: "Введите код",
                size: 20,
                textAlign: TextAlign.center,
              ),
              StandardText(
                  textAlign: TextAlign.center,
                  text:
                      "Одноразовый код был отправлен на номер\n${state.phone}"),
              PinCodeTextField(
                errorAnimationController: errorController,
                animationType: AnimationType.fade,
                enabled: true,
                autoDisposeControllers: false,
                textStyle: const TextStyle(
                    color: AppColors.fieldText,
                    fontWeight: FontWeight.bold,
                    fontSize: 20),
                autoFocus: true,
                mainAxisAlignment: MainAxisAlignment.center,
                appContext: context,
                pastedTextStyle: const TextStyle(
                    color: AppColors.fieldText,
                    fontWeight: FontWeight.bold,
                    fontSize: 20),
                length: 4,
                obscureText: false,
                blinkWhenObscuring: false,
                enableActiveFill: true,
                pinTheme: PinTheme(
                    fieldOuterPadding:
                        const EdgeInsets.symmetric(horizontal: 10),
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(18.5),
                    activeColor: Colors.transparent,
                    selectedColor: Colors.transparent,
                    inactiveColor: AppColors.mainKsc,
                    borderWidth: 0,
                    fieldHeight: 65,
                    fieldWidth: 65,
                    activeFillColor: AppColors.white,
                    selectedFillColor: AppColors.white,
                    inactiveFillColor: AppColors.white),
                cursorColor: AppColors.fieldText,
                controller: textEditingController,
                keyboardType: TextInputType.number,
                onTap: () {
                  setState(() {
                    hasError = false;
                  });
                },
                onCompleted: (pin) {
                  print(pin);
                  context.read<SmsCubit>().validSms(pin);
                  textEditingController.text = '';
                },
              ),
              // StandardText(
              //     textAlign: TextAlign.center,
              //     text: "Не пришел код? Напишите нам!"),
              SizedBox(),
              SizedBox(),
              SizedBox(),
              SizedBox(),
            ],
          );
        }));
  }
}
