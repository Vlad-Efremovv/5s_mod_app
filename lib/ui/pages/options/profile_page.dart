import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/ui/common/style/standard_text.dart';
import 'package:lean_production/ui/common/style/title_text.dart';
import 'package:lean_production/ui/common/widgets/navigation_button.dart';
import 'package:lean_production/ui/common/widgets/card.dart';
import 'package:lean_production/ui/common/widgets/flutter_toast.dart';
import 'package:lean_production/ui/common/widgets/history.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../global.dart';
import '../../../main.dart';
import '../../../network/until/result_state.dart';
import '../../common/routes/names.dart';
import '../../common/style/app_text.dart';
import '../../common/values/colors.dart';
import '../../common/widgets/alert_dialog.dart';
import 'bloc/options_cubit.dart';
import 'bloc/options_state.dart';

/// Профиль сотрудника
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: AppText(text: "Мой профиль"), actions: [
          // обновление инфы
          IconButton(
              onPressed: () => context.read<OptionsCubit>().loadData(),
              icon: const Icon(Icons.refresh_outlined, color: Colors.black))
        ]),
        body: BlocConsumer<OptionsCubit, OptionsState>(
            listener: (context, state) {},
            builder: (context, state) {
              return SafeArea(
                  child: SingleChildScrollView(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: TitleText(
                        textAlign: TextAlign.center,
                        text: state.fullName,
                        size: 18,
                      ),
                    ),
                    if (state.fullName == '') ...{
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Shimmer.fromColors(
                              baseColor: Colors.white,
                              highlightColor: Colors.grey.withOpacity(.75),
                              child: Container(
                                height: 300,
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(.3),
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(8.0))),
                              ),
                            ),
                          ],
                        ),
                      )
                    } else ...{
                      CustomCard(
                          widths: double.infinity,
                          child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    const TitleText(
                                      text: "Обо мне",
                                      size: 18,
                                    ),
                                    const SizedBox(height: 10),
                                    customRow("Сокращение", state.name),
                                    customRow("СНИЛС", state.snils),
                                    customRow("Роль", state.role),
                                    customRow("Должность", state.position),
                                    customRow("Организация", state.mainOrg),
                                    customRow("Участок", state.division),
                                    customRow("Смена", state.shift),
                                    customRow("Уровень", "${state.level} С"),
                                  ]))),

                      // Просмотри истории аудита дивизиона (откроет поп с тестами)
                      InkWell(
                          onTap: () {
                            if (state.auditHistory is Data) {
                              state.auditHistory.whenOrNull(
                                  data: (data) => showDialog(
                                      context: context,
                                      builder: (BuildContext dialogContext) {
                                        return History(
                                            detailInfo: false,
                                            history: data,
                                            onPressed: () => navigatorKey
                                                .currentState
                                                ?.pop());
                                      }));
                            } else {
                              toastInfo(
                                  msg: "Ошибка загрузки\nПовторите позже");
                            }
                          },
                          child: const CustomCard(
                              widths: double.infinity,
                              child: Padding(
                                  padding: EdgeInsets.all(20),
                                  child: TitleText(
                                    text: "История аудитов",
                                    size: 18,
                                  ))))
                    },
                    CustomCard(
                        widths: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const TitleText(
                                text: "Настройки",
                                size: 18,
                              ),
                              const SizedBox(height: 10),

                              // кнопка изменения пароля
                              InkWell(
                                  onTap: () async {
                                    await Global.secureStorageService
                                        .deleteSecureData("pin");
                                    navigatorKey.currentState
                                        ?.pushNamedAndRemoveUntil(
                                      AppRoutes.AUTH_PIN,
                                      (route) => false,
                                    );
                                  },
                                  child: customRow("Изменить пароль", "")),
                              const SizedBox(height: 10),

                              // перезод для обратной связи (не используется) (шлет мне на почту смс va.efremov, меняется на беке)
                              InkWell(
                                  onTap: () => navigatorKey.currentState
                                      ?.pushNamed(AppRoutes.SUPPORT),
                                  child: customRow("Служба поддержки", "")),
                              const SizedBox(height: 10),

                              // переход на обновлнеи версии
                              InkWell(
                                onTap: () async {
                                  const url =
                                      'https://cloud.kscgroup.ru/index.php/s/dgHsJxdA3S5JNJM';
                                  if (await canLaunch(url)) {
                                    await launch(url);
                                  } else {
                                    throw 'Could not launch $url';
                                  }
                                  //await FlutterWebBrowser.openWebPage(url: url);
                                },
                                child: customRow("Версия приложения",
                                    state.currentAppVersion),
                              ),
                            ],
                          ),
                        )),
                    buttonForward(
                      "Выход",
                      () async {
                        showDialog<void>(
                            context: context,
                            builder: (BuildContext dialogContext) {
                              return CustomAlertDialog(
                                  title: 'Вы хотите выйти?',
                                  child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [

                                        // вернет на главную
                                        ButtonCard(
                                          elevation: 0,
                                          radius: 10,
                                          color: AppColors.buttonDisabled,
                                          onPressed: () =>
                                              navigatorKey.currentState?.pop(),
                                          child: const StandardText(
                                              text: "Отмена",
                                              color: AppColors.fieldText),
                                        ),

                                        // выйдет из ака
                                        ButtonCard(
                                            elevation: 0,
                                            radius: 10,
                                            color: AppColors.buttonDefault,
                                            onPressed: () async {
                                              await Global.secureStorageService
                                                  .deleteAllSecureData();
                                              navigatorKey.currentState
                                                  ?.pushNamedAndRemoveUntil(
                                                AppRoutes.AUTH,
                                                (route) => false,
                                              );
                                            },
                                            child: const StandardText(
                                                text: "Выход",
                                                color: AppColors.white))
                                      ]));
                            });
                      },
                      color: AppColors.buttonDisabled,
                      colorTxt: AppColors.txtMain,
                      radius: 20,
                    )
                  ])));
            }));
  }

  SizedBox customRow(String title, String subject) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Row(
          children: [
            Expanded(
                flex: 3,
                child: StandardText(
                  text: title,
                  textAlign: TextAlign.start,
                )),
            Expanded(
                flex: 4,
                child: StandardText(
                  text: subject,
                  textAlign: TextAlign.start,
                ))
          ],
        ),
      ),
    );
  }
}
