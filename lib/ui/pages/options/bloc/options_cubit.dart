import 'package:bloc/bloc.dart';
import 'package:lean_production/network/model/user_info_entity.dart';
import 'package:lean_production/network/until/result_state.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../../global.dart';
import '../../../../network/api/auth_api.dart';
import 'options_state.dart';

class OptionsCubit extends Cubit<OptionsState> {
  OptionsCubit()
      : super(OptionsState(
          auth: true,
          role: '',
          roleId: 1,
          fullName: '',
          name: '',
          snils: '',
          division: '',
          mainOrg: '',
          position: '',
          shift: '',
          level: 1,
          appVersion: '',
          currentAppVersion: '',
          auditHistory: const ResultState.idle(),
        ));

  loadData() async {
    emit(state.copyWith(
      auth: true,
      auditHistory: const ResultState.loading(),
      currentAppVersion: (await PackageInfo.fromPlatform()).version,
    ));

    final response =
        await ApiClientAuth().userInfo().timeout(const Duration(seconds: 25));

    response.when(success: (data) async {
      await saveInfo(data.userInfo);

      emit(
        state.copyWith(
          auth: true,
          role: data.userInfo.role.name,
          roleId: data.userInfo.role.id,
          fullName: data.userInfo.fullName,
          name: data.userInfo.userName,
          snils: data.userInfo.snils,
          division: data.userInfo.division.name,
          mainOrg: data.userInfo.mainOrg.name,
          shift: data.userInfo.shift.name,
          position: data.userInfo.position.name,
          level: data.userInfo.division.level,
          appVersion: data.userInfo.appVersion,
          auditHistory: ResultState.data(data.auditHistory ?? []),
        ),
      );
    }, fail: (error) {
      print(error);

      emit(state.copyWith(
          auth: error == "401" ? false : true,
          roleId: 1,
          auditHistory: ResultState.error(error)));
    });
  }

  saveInfo(UserInfoUserInfoEntity userInfo) async {
    await Global.secureStorageService
        .writeSecureData('fullName', userInfo.fullName);
    await Global.secureStorageService
        .writeSecureData('userName', userInfo.userName);
    await Global.secureStorageService
        .writeSecureData('role', userInfo.role.name);
    await Global.secureStorageService
        .writeSecureData('roleId', userInfo.role.id.toString());
    await Global.secureStorageService
        .writeSecureData('division', userInfo.division.name);
    await Global.secureStorageService
        .writeSecureData('divisionId', userInfo.division.id.toString());
    await Global.secureStorageService
        .writeSecureData('mainOrg', userInfo.mainOrg.name);
    await Global.secureStorageService
        .writeSecureData('position', userInfo.position.name);
    await Global.secureStorageService
        .writeSecureData('divisionLevel', userInfo.division.level.toString());
  }
}
