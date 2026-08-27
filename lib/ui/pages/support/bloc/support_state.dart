import 'package:lean_production/network/until/result_state.dart';

import '../../../../network/model/support_my_report_entity.dart';

class SupportState {
  final ResultState<List<SupportMyReportAllReportEntity>> allReport;

  const SupportState({required this.allReport});

  SupportState copyWith({ResultState<List<SupportMyReportAllReportEntity>>? allReport}) {
    return SupportState(allReport: allReport ?? this.allReport);
  }
}
