import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/network/until/result_state.dart';


import '../../../../../../network/api/analytic.dart';
import 'indicator_state.dart';

class IndicatorCubit extends Cubit<IndicatorState> {
  IndicatorCubit()
      : super(IndicatorState(
          division: const ResultState.idle(),
          indicator: [],
        ));

  loadData() async {
    emit(state.copyWith(
      division: const ResultState.loading(),
      indicator: [],
    ));

    final response = await ApiClientAnalytic().getIndicator();
    response.when(success: (data) {
      emit(state.copyWith(
        division: ResultState.data(data.allDivision ?? []),
        indicator: data.passedSelfAudit,
      ));
    }, fail: (error) {
      emit(state.copyWith(
        division: ResultState.error(error),
        indicator: [],
      ));
    });
  }
}
