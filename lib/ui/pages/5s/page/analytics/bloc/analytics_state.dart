import 'package:lean_production/network/model/analytics_get_analytics_entity.dart';
import 'package:lean_production/network/until/result_state.dart';

class AnalyticsState {
  final ResultState<List<AnalyticsGetAnalyticsAnalyticsEntity>> division;

  AnalyticsState({
    required this.division,
  });

  AnalyticsState copyWith({
    ResultState<List<AnalyticsGetAnalyticsAnalyticsEntity>>? division,
  }) {
    return AnalyticsState(
      division: division ?? this.division,
    );
  }
}
