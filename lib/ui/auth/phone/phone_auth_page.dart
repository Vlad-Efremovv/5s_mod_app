import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/network/until/result_state.dart';
import 'package:lean_production/ui/auth/phone/widget/report.dart';
import 'package:lean_production/ui/common/values/colors.dart';
import 'package:lean_production/ui/common/widgets/custom_text_field.dart';
import 'package:lean_production/ui/common/widgets/loading.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../../../main.dart';
import '../../common/routes/names.dart';
import '../../common/style/bug_text.dart';
import '../../common/style/gray_box_decoration.dart';
import '../../common/style/size_text.dart';
import 'bloc/phone_cubit.dart';
import 'bloc/phone_state.dart';

class PhonePage extends StatefulWidget {
  const PhonePage({super.key});

  @override
  State<PhonePage> createState() => _PhonePageState();
}

class _PhonePageState extends State<PhonePage> {
  TextEditingController textEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<PhoneCubit>().loadData();
  }

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Получаем данные о размерах экрана и клавиатуре
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    final availableHeight = MediaQuery.of(context).size.height - keyboardHeight;

    return Scaffold(
        appBar: AppBar(),
        body: BlocConsumer<PhoneCubit, PhoneState>(
          listener: (context, state) {
            if (state.phoneNumber is Data) {
              navigatorKey.currentState?.pushNamed(AppRoutes.AUTH_SMS);
            }

            //используется как индикатор что аккаунт активен
            if (state.phoneNumber is Error) {
              navigatorKey.currentState?.pushNamed(AppRoutes.AUTH_PIN);
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  if (availableHeight > 350)
                    Expanded(
                        flex: 1,
                        child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                gradient: const LinearGradient(
                                  colors: [
                                    AppColors.mainKscDark,
                                    AppColors.mainKsc
                                  ],
                                  begin: Alignment.topRight,
                                  end: Alignment.bottomLeft,
                                )),
                            child: Padding(
                                padding: EdgeInsets.all(
                                    MediaQuery.of(context).size.width / 6),
                                child:
                                    Image.asset("assets/icons/ksc_log.png"))))
                  else
                    SizedBox(),
                  Expanded(
                      flex: 1,
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 10),
                            const BigText(text: "Вход в аккаунт", size: 32),
                            const SizedBox(height: 20),
                            InkWell(
                                onTap: () => showDialog(
                                    context: context,
                                    builder: (context) => ReportDialog(), // окно для заявки на починку номера телефона
                                    ),
                                child: RichText(
                                    textDirection: TextDirection.ltr,
                                    text: TextSpan(
                                        style: TextStyle(
                                            fontSize: getTextSize(16),
                                            color: Colors.black87,
                                            letterSpacing: .2),
                                        children: [
                                          TextSpan(
                                              text:
                                                  "Если у вас возникли проблемы с входом в приложение, ",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w400)),
                                          TextSpan(
                                              text: "напишите нам!",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w800,
                                                  decoration:
                                                      TextDecoration.underline,
                                                  decorationStyle:
                                                      TextDecorationStyle.solid,
                                                  decorationColor:
                                                      Colors.black87,
                                                  decorationThickness: 1.5))
                                        ]))),
                            const SizedBox(height: 30),
                            Row(mainAxisSize: MainAxisSize.min, children: [
                              Expanded(
                                  flex: 8,
                                  child: CustomTextFielders(
                                      controller: textEditingController,
                                      hintText: "Номер телефона",
                                      textInputType: TextInputType.phone,
                                      inputFormatters: [
                                        MaskTextInputFormatter(
                                          mask: '+7 (###) ###-##-##',
                                          filter: {"#": RegExp(r'[0-9]')},
                                          type: MaskAutoCompletionType.lazy,
                                        )
                                      ],
                                      newValue: (text) {
                                        textEditingController.text = text;
                                      })),
                              Expanded(
                                  flex: 2,
                                  child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          if (state.phoneNumber is Loading)
                                            return;

                                          context.read<PhoneCubit>().validPhone(
                                              textEditingController.text);
                                        });
                                      },
                                      child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10),
                                          child: Container(
                                            decoration: grayBoxDecoration(),
                                            height: 60,
                                            child: state.phoneNumber is Loading
                                                ? const LoadingAnimation(
                                                    icon: Icon(Icons.sync))
                                                : const Icon(Icons
                                                    .navigate_next_outlined),
                                          ))))
                            ]),
                          ],
                        ),
                      ))
                ],
              ),
            );
          },
        ));
  }
}
