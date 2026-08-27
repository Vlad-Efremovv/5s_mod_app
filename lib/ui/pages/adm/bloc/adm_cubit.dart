import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/network/until/result_state.dart';
import 'package:lean_production/ui/common/widgets/flutter_toast.dart';

import '../../../../network/api/adm.dart';
import '../../../../network/model/user_get_admin_entity.dart';
import 'adm_state.dart';

class AdmCubit extends Cubit<AdmState> {
  AdmCubit()
      : super(const AdmState(
          allDivision: [],
          allRole: [],
          allShift: [],
          allUses: ResultState.idle(),
          selectEl: 1,
        ));

  loadData() async {
    emit(state.copyWith(allUses: const ResultState.loading()));

    final result = await ApiClientAdmin().getAdmin();
    result.when(
        success: (data) => emit(state.copyWith(
              allDivision: data.allDivision ?? [],
              allRole: data.allRole ?? [],
              allShift: data.allShift ?? [],
              allUses: ResultState.data((data.allUses ?? [])
                ..sort((a, b) => a.fullName.compareTo(b.fullName))),
            )),
        fail: (error) =>
            emit(state.copyWith(allUses: ResultState.error(error))));
  }

  saveEditUser(UserGetAdminAllUsesEntity userEdit) async {
    print(userEdit);

    emit(state.copyWith(allUses: const ResultState.loading()));

    final result = await ApiClientAdmin().postSaveUser(userEdit);
    result.when(
      success: (data) => {
        toastInfo(msg: "Сохранено"),
        emit(state.copyWith(
          allDivision: data.allDivision ?? [],
          allRole: data.allRole ?? [],
          allShift: data.allShift ?? [],
          allUses: ResultState.data((data.allUses ?? [])
            ..sort((a, b) => a.fullName.compareTo(b.fullName))),
        )),
      },
      fail: (error) => {
        toastInfo(msg: "Ошибка сохранения"),
        emit(state.copyWith(allUses: ResultState.error(error))),
        loadData(),
      },
    );
  }

  selectEl(int index) {
    emit(state.copyWith(selectEl: index));
  }
}
