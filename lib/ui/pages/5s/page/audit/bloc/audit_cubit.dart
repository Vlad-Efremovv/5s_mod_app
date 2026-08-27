import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/global.dart';

import '../../../../../../network/api/audit.dart';
import '../../../../../../network/api/event_plan.dart';
import '../../../../../../network/until/result_state.dart';
import '../../../../../common/widgets/flutter_toast.dart';
import 'audit_state.dart';

class AuditCubit extends Cubit<AuditState> {
  AuditCubit()
      : super(
          AuditState(
            allAudit: const ResultState.idle(),
            passedAudit: const ResultState.idle(),
            allDivision: [],
            employee: const ResultState.idle(),
            buttonNavigateName: [],
            role: 1,
            divisionId: 0,
          ),
        );

  loadData() async {
    emit(state.copyWith(
      allAudit: const ResultState.loading(),
      passedAudit: const ResultState.loading(),
    ));

    final roleId = int.parse(
        (await Global.secureStorageService.readSecureData("roleId"))
            .toString());

    final divisionId = int.parse(
        (await Global.secureStorageService.readSecureData("divisionId"))
            .toString());

    final result = await ApiClientAudit().getAuditsAndPassed();
    result.when(success: (data) {
      emit(state.copyWith(
        allAudit: ResultState.data((data.allAudit ?? [])
          ..sort((a, b) => a.testLevel.compareTo(b.testLevel))),
        passedAudit: ResultState.data((data.passedAudit ?? [])
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt))),
        allDivision: data.allDivision,
        employee: ResultState.data(data.employee ?? []),
        buttonNavigateName: roleId == 2 ? ["Тесты"] : ["Тесты", "Результаты"],
        role: roleId,
        divisionId: divisionId,
      ));
    }, fail: (error) {
      print(error);
      emit(state.copyWith(
        allAudit: ResultState.error(error),
        passedAudit: ResultState.error(error),
        allDivision: [],
        buttonNavigateName: roleId == 2 ? ["Тесты"] : ["Тесты", "Результаты"],
        role: roleId,
        divisionId: divisionId,
      ));
    });
  }

  generateEventPlan(Map<String, Object> data) async {
    final result = await ApiClientEventPlan().generateEventPlan(data);

    result.when(success: (data) {
      toastInfo(msg: data.message);
    }, fail: (error) {
      print(error);
      toastInfo(msg: error);
    });
  }
}
