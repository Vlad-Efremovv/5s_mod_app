import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lean_production/farebase.dart';
import 'package:lean_production/global.dart';
import 'package:lean_production/network/api/auth_api.dart';
import 'package:lean_production/network/until/result_state.dart';
import 'package:lean_production/ui/common/widgets/flutter_toast.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'sms_state.dart';

class SmsCubit extends Cubit<SmsState> {
  SmsCubit()
      : super(SmsState(
          phone: "",
          sms: const ResultState.idle(),
        ));

  loadData() async {
    emit(state.copyWith(
        phone:
            await Global.secureStorageService.readSecureData("phoneNumber")));
  }

  validSms(String sms) async {
    emit(state.copyWith(sms: const ResultState.loading()));
    try {
      int.parse(sms);
      if (sms.length == 4) {
        final result =
            await ApiClientAuth().registerSession((await _smsCheck(sms)));

        result.when(success: (data) async {
          Global.secureStorageService.deleteAllSecureData();

          await Global.secureStorageService.writeSecureData('GUID', data.GUID);
          await Global.secureStorageService
              .writeSecureToken(data.accessToken, data.refreshToken);

          emit(state.copyWith(sms: ResultState.data(data)));
        }, fail: (error) {
          toastInfo(msg: "Неверный одноразовый код");
          emit(state.copyWith(sms: const ResultState.idle()));
        });
      } else {
        toastInfo(msg: "Введен не полный код");
        emit(state.copyWith(sms: const ResultState.idle()));
      }
    } catch (e) {
      toastInfo(msg: "Ошибка ввода одноразового кода");
    }
  }

  Future<Map<String, dynamic>> _smsCheck(String smsCode) async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    late Map<String, dynamic> data = {};
    String notificationToken = FirebasePush.token;
    String sessionId =
        (await Global.secureStorageService.readSecureData("sessionId"))
            .toString();

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;

      data = {
        "sessionId": sessionId,
        "smsCode": smsCode,
        "deviceType": androidInfo.device,
        "deviceModel": androidInfo.model,
        "deviceVersion": androidInfo.version.release,
        "appVersion": packageInfo.version,
        "notificationToken": notificationToken
      };
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;

      data = {
        "sessionId": sessionId,
        "smsCode": smsCode,
        "deviceType": iosInfo.model,
        "deviceModel": iosInfo.utsname.machine,
        "deviceVersion": iosInfo.systemVersion,
        "appVersion": packageInfo.version,
        "notificationToken": notificationToken
      };
    }
    await Global.secureStorageService
        .writeSecureData("appVersion", packageInfo.version.toString());

    return data;
  }
}
