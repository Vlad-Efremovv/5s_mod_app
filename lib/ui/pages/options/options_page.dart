import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lean_production/main.dart';
import 'package:lean_production/ui/common/routes/names.dart';
import 'package:lean_production/ui/common/style/standard_text.dart';
import 'package:lean_production/ui/common/style/title_text.dart';
import 'package:lean_production/ui/common/widgets/card.dart';
import 'package:lean_production/ui/common/widgets/flutter_toast.dart';
import 'package:lean_production/ui/common/widgets/loading.dart';

import '../../../global.dart';
import '../../common/values/colors.dart';
import '../../common/widgets/app_bar.dart';
import '../../common/widgets/new_version.dart';
import 'bloc/options_cubit.dart';
import 'bloc/options_state.dart';
import 'constant/role_rout_svg_name.dart';

/// главная страница (меню)
class OptionsPage extends StatefulWidget {
  const OptionsPage({super.key});

  @override
  State<OptionsPage> createState() => _OptionsPageState();
}

class _OptionsPageState extends State<OptionsPage> {
  final List<List<String>> WEB_LIST = Wed_RoutSvgName;
  late List<List<String>> ROLE_LIST = Operator_RoutSvgName;

  @override
  void initState() {
    context.read<OptionsCubit>().loadData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainKsc,
      appBar: AppBar(
        // кнопка для перехода в профиль
        leading: Container(
          decoration: const BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            //borderRadius: BorderRadius.all(Radius.circular(100)),
          ),
          margin: const EdgeInsets.only(left: 15),
          child: Center(
            child: IconButton(
              color: AppColors.white,
              icon: const Icon(Icons.menu, color: Colors.black),
              onPressed: () {
                navigatorKey.currentState?.pushNamed(AppRoutes.PROFILE);
              },
            ),
          ),
        ),
        title: const AppBarKscLogo(color: AppColors.white),
        actions: const [
          Icon(Icons.menu, color: Colors.transparent),
          Icon(Icons.menu, color: Colors.transparent)
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 30),
        child: Container(
          padding: const EdgeInsets.only(top: 20),
          decoration: const BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25), topRight: Radius.circular(25))),
          width: double.infinity,
          height: double.infinity,
          child: BlocConsumer<OptionsCubit, OptionsState>(
            listener: (context, state) async {
              state.auditHistory.mapOrNull(data: (data) {
                if (int.parse(state.appVersion.replaceAll('.', '')) >
                    int.parse(state.currentAppVersion.replaceAll('.', ''))) {
                  newVersion(context);
                }

                //toastInfo(msg: "${int.parse(state.appVersion.replaceAll('.', ''))}");
                //toastInfo(msg: "${int.parse(state.currentAppVersion.replaceAll('.', ''))}");

                // набор карточек в зависимости от роли чела
                switch (state.roleId) {
                  case 1:
                    ROLE_LIST = Operator_RoutSvgName;
                    break;
                  case 2:
                    ROLE_LIST = Master_RoutSvgName;
                    break;
                  case 3:
                    ROLE_LIST = Expert_RoutSvgName;
                    break;
                  case 4:
                    ROLE_LIST = Guidance_RoutSvgName;
                    break;
                  default:
                    ROLE_LIST = Operator_RoutSvgName;
                }
              });

              var connectivityResult =
                  await (Connectivity().checkConnectivity());
              if (connectivityResult == ConnectivityResult.none) {
                toastInfo(
                    msg:
                        "Нет соединения с интернетом.\nПожалуйста, проверьте свои настройки.");
              } else if (!state.auth) {

                // если токен умер то выкидывает на авторизацию
                await Global.secureStorageService.deleteAllSecureData();
                navigatorKey.currentState
                    ?.pushNamedAndRemoveUntil(AppRoutes.AUTH, (route) => false);
                toastInfo(
                    msg: "Ваши данные устарели\nПройдите авторизацию заново");
              }
            },
            builder: (context, state) {
              return state.auditHistory.when(
                  idle: () => const LoadingAnimation(),
                  loading: () => const LoadingAnimation(),
                  error: (error) => Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(
                                child: GestureDetector(
                                    onTap: () =>
                                        context.read<OptionsCubit>().loadData(),
                                    child: SvgPicture.asset(
                                      "assets/icons/error_log.svg",
                                      width: 100,
                                      height: 100,
                                      color: AppColors.mainKsc,
                                    )))
                          ]),
                  data: (data) => Padding(
                      padding: const EdgeInsets.all(15),
                      child: SingleChildScrollView(
                          child: Column(children: [
                            /// загрузка веб сайтов
                        ...List.generate(
                            WEB_LIST.length,
                            (index) => InkWell(
                                onTap: () {
                                  navigatorKey.currentState
                                      ?.pushNamed(WEB_LIST[index][0]);
                                },
                                child: CustomCard(
                                    widths: double.infinity,
                                    child: Padding(
                                        padding: const EdgeInsets.all(15),
                                        child: customRow(
                                          WEB_LIST[index][1],
                                          WEB_LIST[index][2],
                                        ))))),

                        // раздел с основными картами для перхода
                        CustomCard(
                            widths: double.infinity,
                            child: Column(children: [
                              const Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Row(children: [
                                    TitleText(text: "Производство")
                                  ])),
                              ...List.generate(
                                  ROLE_LIST.length,
                                  (index) => InkWell(
                                      onTap: () {
                                        navigatorKey.currentState
                                            ?.pushNamed(ROLE_LIST[index][0]);
                                      },
                                      child: Padding(
                                          padding: const EdgeInsets.all(15),
                                          child: customRow(
                                            ROLE_LIST[index][1],
                                            ROLE_LIST[index][2],
                                          ))))
                            ]))
                      ]))));
            },
          ),
        ),
      ),
    );
  }

  Row customRow(String asset, String title) {
    return Row(children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: SvgPicture.asset(
          asset,
          width: 35,
          height: 35,
        ),
      ),
      Expanded(child: StandardText(text: title, textAlign: TextAlign.start))
    ]);
  }
}
