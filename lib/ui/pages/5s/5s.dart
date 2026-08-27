import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../main.dart';
import '../../common/style/app_text.dart';
import '../../common/style/standard_text.dart';
import '../../common/widgets/card.dart';
import 'bloc/5s_cubit.dart';
import 'bloc/5s_state.dart';
import 'constant/constant.dart';

class S_Page extends StatefulWidget {
  const S_Page({super.key});

  @override
  State<S_Page> createState() => _S_PageState();
}

class _S_PageState extends State<S_Page> {
  late List<List<String>> ROLE_LIST = Operator_RoutSvgName;

  @override
  void initState() {
    context.read<S_Cubit>().load();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: AppText(text: "5C Производство")),
        body: BlocConsumer<S_Cubit, S_State>(listener: (context, state) {
          ///список который будет отображаться в зависимости от роли пользака
          state.roleId.mapOrNull(data: (data) {
            switch (int.parse(data.data.toString())) {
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
        }, builder: (context, state) {
          return Padding(
              padding: const EdgeInsets.only(
                left: 15,
                right: 15,
                top: 40,
              ),
              child: Column(
                  children: List.generate(
                      ROLE_LIST.length,
                      (index) => CustomCard(
                          widths: double.infinity,
                          child: InkWell(
                              onTap: () => navigatorKey.currentState
                                  ?.pushNamed(ROLE_LIST[index][0]),
                              child: Padding(
                                  padding: const EdgeInsets.all(15),
                                  child: customRow(
                                    ROLE_LIST[index][1],
                                    ROLE_LIST[index][2],
                                  )))))));
        }));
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
