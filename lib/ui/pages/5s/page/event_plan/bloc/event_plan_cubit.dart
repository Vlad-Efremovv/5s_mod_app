import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/global.dart';
import 'package:lean_production/network/api/event_plan.dart';
import 'package:lean_production/network/until/result_state.dart';
import 'package:lean_production/ui/pages/5s/common/class/assignment_remove.dart';

import '../../../../../../network/api/selfaudit.dart';
import '../../../../../common/widgets/flutter_toast.dart';
import 'event_plan_state.dart';

class EventPlanCubit extends Cubit<EventPlanState> {
  EventPlanCubit()
      : super(EventPlanState(
          assigned: const ResultState.idle(),
          passedMy: const ResultState.idle(),
          passedEmp: const ResultState.idle(),
          buttonNavigateName: [],
          subMenusButtonNavigateName: [],
          role: 0,
          divisionId: 0,
        ));

  loadData() async {
    final roleId = int.parse(
        (await Global.secureStorageService.readSecureData("roleId"))
            .toString());

    final divisionId = int.parse(
        (await Global.secureStorageService.readSecureData("divisionId"))
            .toString());

    emit(state.copyWith(
      role: roleId,
      divisionId: divisionId,
      buttonNavigateName:
          roleId != 1 ? ["Тесты", "Результаты"] : ["Назначенно", "Пройденно"],
      subMenusButtonNavigateName: [
        "Пройденные\nмной",
        "Пройденные\nподчиненными"
      ],
    ));

    final GUID =
        (await Global.secureStorageService.readSecureData("GUID")).toString();

    final result = await ApiClientEventPlan().getEventPlan();

    result.when(success: (data) {
      emit(state.copyWith(
        assigned: ResultState.data((data.assigned ?? [])
          ..sort((a, b) => b.openAt.compareTo(a.openAt))),
        passedMy: ResultState.data(
            ((data.passed?.where((a) => a.employeeGUID == GUID) ?? []).toList()
              ..sort((a, b) => b.openAt.compareTo(a.openAt)))),
        passedEmp: ResultState.data(
            ((data.passed?.where((a) => a.employeeGUID != GUID) ?? []).toList()
              ..sort((a, b) => b.openAt.compareTo(a.openAt)))),
      ));
    }, fail: (error) {
      emit(state.copyWith(
        assigned: ResultState.error(error),
        passedMy: ResultState.error(error),
        passedEmp: ResultState.error(error),
      ));
    });
  }

  assignRemoveTest(List<AssignmentRemoveClass> data) async {
    for (var el in data) {
      var dto = {
        "employeeGuid": el.employeeGUID,
        "testGuid": el.testGUID,
        "createdAt": el.createdAt,
        "userTestId": el.testId
      };

      print(dto);

      final result = await ApiClientSelfAudit().postToggleAssign(dto);

      result.when(success: (data) {
        toastInfo(msg: data.message);
      }, fail: (error) {
        print(error);
        toastInfo(msg: "Ошибка назначения");
      });
    }

    loadData();
  }
}
