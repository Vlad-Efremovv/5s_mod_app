import 'package:lean_production/ui/common/style/app_text.dart';
import 'package:lean_production/ui/common/style/data_style.dart';
import 'package:lean_production/ui/common/widgets/history.dart';
import 'package:lean_production/ui/pages/5s/page/questionnaire_form/export.dart';

import 'bloc/analytics_cubit.dart';
import 'bloc/analytics_state.dart';
import 'constant/constant.dart';

/// отображение основной инфы о дивизионе(нах)
class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  @override
  void initState() {
    context.read<AnalyticsCubit>().loadData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: AppText(text: "Аналитика")),
        body: BlocBuilder<AnalyticsCubit, AnalyticsState>(
            builder: (context, state) {
          return state.division.when(
              idle: () => const LoadingAnimation(),
              loading: () => const LoadingAnimation(),
              error: (err) => Center(
                  child: StandardText(
                      text: "Ошибка при загрузке данных, попробуйте снова ")),
              data: (data) => SingleChildScrollView(
                      child: Column(
                          children: List.generate(data.length, (index) {
                    final subjectList = [
                      data[index].level.toString(),
                      data[index].countOp.toString(),
                      data[index].countShift.toString(),
                      DateTime.tryParse(data[index].lastAudit) != null
                          ? getDateFormat(data[index].lastAudit)
                          : data[index].lastAudit
                    ];

                    return InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext dialogContext) {
                            return History(
                              detailInfo: false,
                              history: data[index].auditHistory
                                ..sort
                                ..sort((a, b) =>
                                    b.createdAt.compareTo(a.createdAt)),
                              onPressed: () {
                                Navigator.of(dialogContext).pop();
                              },
                            );
                          },
                        );
                      },
                      child: CustomCard(
                          widths: double.infinity,
                          child: Padding(
                              padding: const EdgeInsets.all(15),
                              child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    TitleText(
                                        text: data[index].name,
                                        textAlign: TextAlign.start),
                                    ...List.generate(
                                        Analytics_Row.length,
                                        (ind) => StandardText(
                                            textAlign: TextAlign.start,
                                            text:
                                                "${Analytics_Row[ind]}:\t\t${subjectList[ind]}"))
                                  ]))),
                    );
                  }))));
        }));
  }
}
