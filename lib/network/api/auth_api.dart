import 'package:lean_production/network/constant/constant_url.dart';
import 'package:lean_production/network/until/api_status.dart';
import 'package:lean_production/network/until/http_template.dart';

import '../model/auth_commit_sms_code_entity.dart';
import '../model/user_info_entity.dart';

class ApiClientAuth {
  /// Отправка мобильного сообщения
  Future<ApiStatus<String>> registerPhone({required phoneNumber}) async {
    try {
      final response = await Template().postHttp(
        AppConstantUrl.GET_SMS,
        {'phoneNumber': phoneNumber},
      ).timeout(const Duration(seconds: 25));
      return ApiStatus.success(response["sessionId"]);
    } catch (e) {
      return ApiStatus.fail(e.toString());
    }
  }

  ///Подтверждение сессии
  Future<ApiStatus<AuthCommitSmsCodeEntity>> registerSession(
      Map<String, dynamic> map) async {
    try {
      final response = await Template().postHttp(
        AppConstantUrl.COMMIT_SMS_CODE,
        map,
      );
      print(response);
      final data = AuthCommitSmsCodeEntity.fromJson(response);
      return ApiStatus.success(data);
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }

  ///Инфа о юзере
  Future<ApiStatus<UserInfoEntity>> userInfo() async {
    try {
      final response = await Template()
          .getHttp(AppConstantUrl.GET_USER_INFO)
          .timeout(const Duration(seconds: 25));
      final data = UserInfoEntity.fromJson(response);
      return ApiStatus.success(data);
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }
}
