import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/main.dart';
import 'package:lean_production/ui/common/routes/names.dart';
import 'package:onscreen_num_keyboard/onscreen_num_keyboard.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../common/style/bug_text.dart';
import '../../common/values/colors.dart';
import 'bloc/pin_cubit.dart';
import 'bloc/pin_state.dart';

class PinPage extends StatefulWidget {
  const PinPage({super.key});

  @override
  State<PinPage> createState() => _PinPageState();
}

class _PinPageState extends State<PinPage> {
  TextEditingController textEditingController = TextEditingController();
  late StreamController<ErrorAnimationType> errorController;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    errorController = StreamController<ErrorAnimationType>();
  }

  @override
  void dispose() {
    if (!mounted) textEditingController.dispose();
    errorController.close();
    super.dispose();
  }

  void onKeyboardTap(String value) {
    if (!mounted) return;
    setState(() {
      textEditingController.text = textEditingController.text + value;
    });
  }

  void clearText() {
    if (!mounted) return;
    setState(() {
      if (textEditingController.text.isNotEmpty) {
        textEditingController.text = textEditingController.text
            .substring(0, textEditingController.text.length - 1);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    FocusScope.of(context).unfocus();
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            BlocListener<PinCubit, PinState>(
              listener: (context, state) {
                if (state.auth && mounted) {
                  navigatorKey.currentState?.pushNamedAndRemoveUntil(
                    AppRoutes.OPTIONS,
                    (route) => false,
                  );
                }
              },
              child: const SizedBox(),
            ),
            const BigText(text: "Введите пинкод", size: 20),
            PinCodeTextField(
              errorAnimationController: errorController,
              animationType: AnimationType.fade,
              enabled: true,
              textStyle: const TextStyle(
                color: AppColors.fieldText,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
              autoFocus: true,
              appContext: context,
              length: 4,
              obscureText: true,
              enableActiveFill: true,
              pinTheme: PinTheme(
                fieldOuterPadding: const EdgeInsets.symmetric(horizontal: 10),
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(18.5),
                activeColor: Colors.transparent,
                selectedColor: Colors.transparent,
                inactiveColor: AppColors.mainKsc,
                fieldHeight: 65,
                fieldWidth: 65,
                activeFillColor: AppColors.white,
                selectedFillColor: AppColors.white,
                inactiveFillColor: AppColors.white,
              ),
              cursorColor: AppColors.fieldText,
              controller: textEditingController,
              onTap: () {
                setState(() {
                  hasError = false;
                });
              },
                onCompleted: (String pin) async {
                  if (pin.length == 4) {
                    textEditingController.text = '';
                    await context.read<PinCubit>().validPin(pin);
                  }
                }),
            NumericKeyboard(
              onKeyboardTap: onKeyboardTap,
              textStyle: const TextStyle(
                color: AppColors.fieldText,
                fontSize: 28,
                fontWeight: FontWeight.w700,
              ),
              rightButtonFn: clearText,
              rightIcon: const Icon(
                Icons.backspace_outlined,
                color: AppColors.mainKsc,
              ),
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
            ),
          ],
        ),
      ),
    );
  }
}
