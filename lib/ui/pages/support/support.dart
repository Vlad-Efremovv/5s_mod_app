import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:lean_production/network/until/result_state.dart';
import 'package:lean_production/ui/common/style/size_text.dart';
import 'package:lean_production/ui/common/values/colors.dart';
import 'package:lean_production/ui/common/widgets/card.dart';
import 'package:lean_production/ui/common/widgets/custom_text_field.dart';

import '../../common/style/app_text.dart';
import '../../common/style/standard_text.dart';
import '../../common/widgets/loading.dart';
import 'bloc/support_cubit.dart';
import 'bloc/support_state.dart';

/// бесполезный экран для отпавки ошибок мне в почту
class SupportPage extends StatefulWidget {
  const SupportPage({super.key});

  @override
  State<SupportPage> createState() => _SupportPageState();
}

class _SupportPageState extends State<SupportPage> {
  TextEditingController reportTxt = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    context.read<SupportCubit>().load();
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.read<SupportCubit>().stream.listen((state) {
      if (state.allReport is Data) {
        Future.delayed(Duration(milliseconds: 500), () {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: Duration(milliseconds: 500),
            curve: Curves.ease,
          );
        });
      }
    });
  }

  @override
  void dispose() {
    reportTxt.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: AppText(text: "Служба поддержки")),
        body:
            BlocBuilder<SupportCubit, SupportState>(builder: (context, state) {
          return state.allReport.when(
              idle: () => const LoadingAnimation(),
              loading: () => const LoadingAnimation(),
              error: (err) => const Center(
                  child: StandardText(
                      text: "Ошибка при загрузке данных, попробуйте снова")),
              data: (data) => Column(children: [
                    Expanded(
                        child: data.isNotEmpty
                            ? SingleChildScrollView(
                                controller: _scrollController,
                                child: Column(
                                    children: List.generate(
                                        data.length,
                                        (index) => Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.stretch,
                                              children: [
                                                supportCart(
                                                    Alignment.centerRight,
                                                    context,
                                                    data[index].report,
                                                    data[index].createdAt),
                                                if (data[index].feedback !=
                                                        null &&
                                                    data[index].feedbackAt !=
                                                        null)
                                                  supportCart(
                                                      Alignment.centerLeft,
                                                      context,
                                                      data[index].feedback!,
                                                      data[index].feedbackAt!),
                                              ],
                                            ))),
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                    CustomCard(
                                        widths:
                                            MediaQuery.of(context).size.width *
                                                2 /
                                                3,
                                        child: Padding(
                                            padding: const EdgeInsets.all(20),
                                            child: Column(
                                              children: [
                                                Icon(
                                                  Icons.support_agent,
                                                  size: MediaQuery.of(context)
                                                          .size
                                                          .width /
                                                      4,
                                                  color: AppColors.mainKsc,
                                                ),
                                                StandardText(
                                                    textAlign: TextAlign.center,
                                                    text:
                                                        "Пока вы еще не взаимодействовали с нашей службой поддержки."),
                                              ],
                                            )))
                                  ])),
                    Padding(
                        padding: const EdgeInsets.all(15),
                        child: CustomTextFielders(
                            controller: reportTxt,
                            // prefixIcon: IconButton(
                            //   onPressed: () {},
                            //   icon: const Icon(
                            //     Icons.attach_file,
                            //     color: Colors.black45)),
                            hintText: "Сообщение",
                            suffixIcon: IconButton(
                                onPressed: () async {
                                  await context
                                      .read<SupportCubit>()
                                      .newReport(reportTxt.text);
                                  reportTxt.clear();
                                },
                                icon: const Icon(Icons.send,
                                    color: AppColors.mainKsc)),
                            newValue: (text) {}))
                  ]));
        }));
  }

  Align supportCart(
    Alignment alignment,
    BuildContext context,
    String text,
    String date,
  ) {
    DateTime dateTime = DateTime.parse(date);

    return Align(
        alignment: alignment,
        child: CustomCard(
            widths: MediaQuery.of(context).size.width / 2 - 5,
            child: Padding(
                padding: const EdgeInsets.all(7),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      StandardText(text: text),
                      SizedBox(height: 7),
                      StandardText(
                          textAlign: TextAlign.right,
                          size: getTextSize(12),
                          text:
                              DateFormat('HH:mm  dd.MM.yyyy').format(dateTime))
                    ]))));
  }
}
