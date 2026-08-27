import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/network/api/analytic.dart';
import 'package:lean_production/network/until/result_state.dart';

import 'analytics_state.dart';

class AnalyticsCubit extends Cubit<AnalyticsState> {
  AnalyticsCubit()
      : super(AnalyticsState(
          division: const ResultState.idle(),
        ));

  loadData() async {
    emit(state.copyWith(
      division: const ResultState.loading(),
    ));

    final response = await ApiClientAnalytic().getAnalytic();

    response.when(success: (data) {
      emit(state.copyWith(
        division: ResultState.data(data.analytics ?? []),
      ));
    }, fail: (error) {
      emit(state.copyWith(
        division: ResultState.error(error),
      ));
    });
  }
}
