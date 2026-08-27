import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/network/api/support.dart';

import '../../../../../global.dart';
import '../../../../../network/api/auth_api.dart';
import '../../../../../network/until/result_state.dart';
import '../../../common/widgets/flutter_toast.dart';
import 'phone_state.dart';

class PhoneCubit extends Cubit<PhoneState> {
  PhoneCubit()
      : super(PhoneState(
          auth: false,
          phoneNumber: const ResultState.idle(),
        ));

  loadData() async {
    if (await Global.secureStorageService.readSecureData("pin") != null) {
      emit(state.copyWith(phoneNumber: const ResultState.error(null)));
    }
  }

  validPhone(String phone) async {
    emit(state.copyWith(phoneNumber: const ResultState.loading()));

    if (phone.length == 18) {
      final result = await ApiClientAuth()
          .registerPhone(phoneNumber: phone.replaceAll(RegExp(r'[^\d]+'), ''));

      result.when(success: (success) {
        Global.secureStorageService.deleteAllSecureData();

        Global.secureStorageService.writeSecureData('phoneNumber', phone);
        Global.secureStorageService.writeSecureData("sessionId", success);

        toastInfo(msg: "Одноразовый код был отправлен");

        emit(state.copyWith(phoneNumber: ResultState.data(success)));
      }, fail: (error) {
        toastInfo(msg: "При отправки сообщения произошла ошибка");
        emit(state.copyWith(phoneNumber: const ResultState.idle()));
      });
    } else {
      toastInfo(msg: "Введен не полный номер телефона");
      emit(state.copyWith(phoneNumber: const ResultState.idle()));
    }
  }

  report(
      {required String phone,
      required String email,
      required String birthday,
      required String problem}) async {
    final map = {
      "phone": phone,
      "mail": email,
      "birthday": birthday,
      "comment": problem
    };

    final result = await ApiClientSupport().postPhone(map);

    result.when(success: (success) {
      toastInfo(msg: "Запрос был отправлен в службу поддержки");
    }, fail: (error) {
      toastInfo(msg: "Ошибка при отправке запроса в службу поддержки");
    });
  }
}
