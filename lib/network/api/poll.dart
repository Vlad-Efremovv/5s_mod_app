import 'dart:convert';

import 'package:lean_production/network/until/api_status.dart';

import '../constant/constant_url.dart';
import '../model/audit_get_test_entity.dart';
import '../model/standart_response_entity.dart';
import '../until/http_template.dart';

class ApiClientPoll {
  ///level - 0 до 5
  ///type 0 вернет аудиты (10 вопросов)\ 1 самоаудиты (5 вопросов)
  Future<ApiStatus<AuditGetTestEntity>> getTest(
    int level,
    int type,
  ) async {
    try {
      final response =
          await Template().getHttp("${AppConstantUrl.GET_TEST}$level/$type");
      return ApiStatus.success(AuditGetTestEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }

  Future<ApiStatus<AuditGetTestEntity>> getPoolEventPlan(String GUID) async {
    try {
      final response =
          await Template().getHttp("${AppConstantUrl.GET_TEST_EVENT}$GUID");
      return ApiStatus.success(AuditGetTestEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }

  Future<ApiStatus<StandartResponseEntity>> recordingTest(
    int divisionId,
    int testId,
    List<AuditGetTestTestEntity> data,
  ) async {
    try {
      final response = await Template().postHttp(
        AppConstantUrl.RECORDING_TEST,
        jsonEncode({
          "divisionId": divisionId,
          "testId": testId,
          "test": data.map((data) => data.toJson()).toList()
        }),
        skippingBug: true,
      );

      print(response);

      return ApiStatus.success(StandartResponseEntity.fromJson(response));
    } catch (error) {
      return ApiStatus.fail(error.toString());
    }
  }
}
