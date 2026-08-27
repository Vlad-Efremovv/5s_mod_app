import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/global.dart';

import '../../../../network/until/result_state.dart';
import '5s_state.dart';

class S_Cubit extends Cubit<S_State> {
  S_Cubit()
      : super(const S_State(
          roleId: ResultState.idle(),
        ));

  load() async {
    emit(state.copyWith(roleId: const ResultState.loading()));

    final roleId = int.parse(
        ((await Global.secureStorageService.readSecureData("roleId")))
            .toString());

    emit(state.copyWith(roleId: ResultState.data(roleId)));
  }
}
