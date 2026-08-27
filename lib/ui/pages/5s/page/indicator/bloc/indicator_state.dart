import 'package:lean_production/network/until/result_state.dart';

import '../../../../../../network/model/get_indicator_entity.dart';


class IndicatorState {
  final ResultState<List<GetIndicatorAllDivisionEntity>> division;
  final List<GetIndicatorPassedSelfAuditEntity> indicator;

  IndicatorState({
    required this.division,
    required this.indicator,
  });

  IndicatorState copyWith({
    ResultState<List<GetIndicatorAllDivisionEntity>>? division,
    List<GetIndicatorPassedSelfAuditEntity>? indicator,
  }) {
    return IndicatorState(
      division: division ?? this.division,
      indicator: indicator ?? this.indicator,
    );
  }
}
