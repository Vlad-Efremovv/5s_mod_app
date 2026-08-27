import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/ui/common/widgets/history.dart';
import 'package:lean_production/ui/common/widgets/loading.dart';

import '../../../../../network/model/get_indicator_entity.dart';
import '../../../../common/style/app_text.dart';
import '../../../../common/style/standard_text.dart';
import '../../../../common/values/colors.dart';
import '../../../../common/widgets/custom_drop_field.dart';
import 'bloc/indicator_cubit.dart';
import 'bloc/indicator_state.dart';

/// График отображения пройденных само и плана-мп (выбор дивизиона и отображение недели)
class IndicatorPage extends StatefulWidget {
  const IndicatorPage({super.key});

  @override
  State<IndicatorPage> createState() => _IndicatorPageState();
}

class _IndicatorPageState extends State<IndicatorPage> {
  int divisionId = 1;
  List<GetIndicatorPassedSelfAuditEntity> indicatorSort = [];

  bool isDialogOpen = false;

  final Duration animDuration = const Duration(milliseconds: 250);
  int touchedIndex = -1;
  bool isPlaying = false;
  bool allShowValue = false;

  @override
  void initState() {
    load();
    super.initState();
  }

  load() async {
    var stateRead = context.read<IndicatorCubit>();

    await stateRead.loadData();
    divisionId =
        stateRead.state.division.whenOrNull(data: (data) => data.first.id) ?? 1;
    indicatorSort = stateRead.state.indicator
        .where((item) => item.divisionId == divisionId)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppText(text: 'Индикатор'),
        actions: [
          IconButton(
              onPressed: () => setState(() => allShowValue = !allShowValue),
              icon: Icon(!allShowValue
                  ? Icons.remove_red_eye_outlined
                  : Icons.remove_red_eye))
        ],
      ),
      body: BlocBuilder<IndicatorCubit, IndicatorState>(
        builder: (context, state) {
          return state.division.when(
              idle: () => const LoadingAnimation(),
              loading: () => const LoadingAnimation(),
              error: (err) => Center(
                  child: StandardText(
                      text: "Ошибка при загрузке данных, попробуйте снова ")),
              data: (data) {
                return Padding(
                  padding: const EdgeInsets.all(15),
                  child: Stack(
                    children: [
                      Column(children: [
                        // дропер для выбора дивизиона
                        Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                      color:
                                          AppColors.txtSecond.withOpacity(.15),
                                      spreadRadius: 5,
                                      blurRadius: 5)
                                ]),
                            child: CustomDropdownButtonFormField(
                              dropList: data.map((el) => el.name).toList(),
                              onChanged: (selectedValue) {
                                divisionId = data[selectedValue].id;
                                indicatorSort = state.indicator
                                    .where(
                                        (item) => item.divisionId == divisionId)
                                    .toList()
                                  ..sort((a, b) =>
                                      b.createdAt.compareTo(a.createdAt));
                                setState(() {});
                              },
                              size: MediaQuery.of(context).size.width,
                              type: false,
                            ))
                      ]),
                      // график
                      Padding(
                          padding: const EdgeInsets.only(top: 50),
                          child: indicatorSort.isEmpty
                              ? Center(
                                  child: StandardText(
                                  text: "Нет данных",
                                  size: 20,
                                ))
                              : Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                      Expanded(
                                          child: SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              child: SizedBox(
                                                  width: indicatorSort.length *
                                                      115,
                                                  child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 60),
                                                      child: BarChart(
                                                        mainBarData(
                                                            indicatorSort,
                                                            allShowValue),
                                                        swapAnimationDuration:
                                                            animDuration,
                                                      )))))
                                    ]))
                    ],
                  ),
                );
              });
        },
      ),
    );
  }

  BarChartData mainBarData(
      List<GetIndicatorPassedSelfAuditEntity> indicatorSort,
      bool allShowValue) {
    return BarChartData(
      barTouchData: BarTouchData(
        touchTooltipData: BarTouchTooltipData(
          tooltipMargin: 1,
          getTooltipItem: (group, groupIndex, rod, rodIndex) {
            return BarTooltipItem(
              'Неделя ${group.x}\nБаллы ${rod.toY.toInt()}',
              const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            );
          },
        ),
        touchCallback: (barTouchResponse, barTouchResponseSecondary) {
          if (barTouchResponseSecondary != null &&
              barTouchResponseSecondary.spot?.touchedBarGroupIndex != null) {
            touchedIndex = barTouchResponseSecondary.spot!.touchedBarGroupIndex;
            print(touchedIndex);
            setState(() {});

            if (!isDialogOpen) {
              isDialogOpen = true;
              showDialog(
                context: context,
                builder: (BuildContext dialogContext) {
                  return History(
                    detailInfo: true,
                    history: [indicatorSort[touchedIndex]],
                    onPressed: () {
                      Navigator.of(dialogContext).pop();
                    },
                  );
                },
              ).then((_) => isDialogOpen = false);
            }
          }
        },
      ),
      titlesData: FlTitlesData(
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 25,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: const SideTitles(
            reservedSize: 35,
            showTitles: true,
            interval: 4,
          ),
        ),
        rightTitles:
            const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      borderData: FlBorderData(show: false),
      barGroups: List.generate(
        indicatorSort.length,
        (index) => makeGroupData(
          indicatorSort[index].weekNumber,
          indicatorSort[index].resultValue.toDouble(),
          index == touchedIndex || allShowValue,
          isTouched: index == touchedIndex,
        ),
      ),
      gridData: const FlGridData(show: true),
    );
  }

  BarChartGroupData makeGroupData(int x, double y, bool showValue,
      {bool isTouched = false}) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y != 0 ? y : y + .9,
          color: AppColors.mainKsc,
          width: 25,
          borderSide: isTouched
              ? BorderSide(color: AppColors.blueOK, width: 2)
              : BorderSide(color: Colors.transparent, width: 0),
        ),
      ],
      showingTooltipIndicators: showValue ? [0] : [],
    );
  }
}
