import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/network/api/event_plan.dart';
import 'package:lean_production/network/api/selfaudit.dart';
import 'package:lean_production/network/until/result_state.dart';
import 'package:lean_production/ui/common/widgets/flutter_toast.dart';
import 'package:lean_production/ui/pages/5s/common/class/assignment_remove.dart';

import '../../../../../../global.dart';
import 'selfaudit_state.dart';

class SelfAuditCubit extends Cubit<SelfAuditState> {
  SelfAuditCubit()
      : super(SelfAuditState(
          mainStateLoading: const ResultState.idle(),
          assignedSelfAudit: [],
          passedSelfAudit: [],
          allSelfAudit: [],
          employee: [],
          employeeAssign: [],
          employeeDone: [],
          masterSelfAudit: [],
          buttonNavigateName: [],
          roleId: 0,
          divisionId: 0,
        ));

  //todo вот это чудо техники переписать в 1 запрос который возвращает динамично от роли
  loadData() async {
    final roleId = int.parse(
        (await Global.secureStorageService.readSecureData("roleId"))
            .toString());

    final divisionId = int.parse(
        (await Global.secureStorageService.readSecureData("divisionId"))
            .toString());

    emit(state.copyWith(
        //mainStateLoading: const ResultState.loading(),
        roleId: roleId,
        divisionId: divisionId,
        buttonNavigateName: roleId == 1
            ? ["Тесты", "Результаты"]
            : ["Тесты", "Результаты", "Назначить", "Результаты\nподчиненных"]));

    final result = await ApiClientSelfAudit().getSelfAudit();

    result.when(success: (data) {
      emit(state.copyWith(
        mainStateLoading: const ResultState.data(null),
        assignedSelfAudit: (data.assignedSelfAudit ?? [])
          ..sort((a, b) => a.createdAt.compareTo(b.createdAt)),
        passedSelfAudit: (data.passedSelfAudit ?? [])
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
        allSelfAudit: (data.allSelfAudit ?? [])
          ..sort((a, b) => a.testLevel.compareTo(b.testLevel)),
        employee: (data.employee ?? [])
          ..sort((a, b) => a.fullName.compareTo(b.fullName)),
        employeeAssign: (data.employeeAssign ?? [])
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt))
          ..where((el) => (data.allSelfAudit ?? [])
              .map((audit) => audit.testGUID)
              .contains(el.testGUID)),
        employeeDone: (data.employeeDone ?? [])
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt))
          ..where((el) => (data.allSelfAudit ?? [])
              .map((audit) => audit.testGUID)
              .contains(el.testGUID)),
        masterSelfAudit: data.masterSelfAudit ?? [],
      ));
    }, fail: (error) {
      emit(state.copyWith(buttonNavigateName: ["Тесты", "Результаты"]));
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

    // final result = await ApiClientSelfAudit().postToggleAssign(data.map((el) => el.toJson()).toList());
    //
    // result.when(success: (data) {
    //   toastInfo(msg: data.message);
    // }, fail: (error) {
    //   print(error);
    //   toastInfo(msg: "Ошибка");
    // });

    loadData();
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
